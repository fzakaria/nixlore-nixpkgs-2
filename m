From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 10:05:18 +0000
Message-ID: <246943.c1663703191@nixpkgs.nixlore.dev>
In-Reply-To: <246943@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#issuecomment-1663703191
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Global_ `with lib;` is bad. _local_ `with lib;` in front of one section that makes a lot of uses of this attrset is fine by all accounts I have heard
