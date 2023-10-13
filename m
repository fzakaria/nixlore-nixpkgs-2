From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Fri, 13 Oct 2023 10:42:38 +0000
Message-ID: <260641.c1761303214@nixpkgs.nixlore.dev>
In-Reply-To: <260641@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#issuecomment-1761303214
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is not 1:1 cherry-picked, but should be functionally equivalent to https://github.com/python/cpython/commit/c163d7f0b67a568e9b64eeb9c1cbbaa127818596. The diffs on the conftest.c have been taken from there, but applied to the inline conftest.c instead of factoring out to a separate file (which would be difficult to apply to both 3.11 and 3.12).
