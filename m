From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 17 Nov 2022 21:13:21 +0000
Message-ID: <175649.c1319213268@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1319213268
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I validated that (at least `bash`) does not produce a different result between the commits on this branch and the commit just before, when structured attributes is disabled. That gives me confidence that it at least doesn't regress non-structuredattrs builds.

(Checked using content-addressed builds to reduce noisy diffs, other than https://github.com/NixOS/nixpkgs/issues/151475 I didn't see any diffs -> glibc hash was different)
