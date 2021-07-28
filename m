From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.15.15 -> 0.16.0
Date: Wed, 28 Jul 2021 20:31:56 +0000
Message-ID: <131821.c888601871@nixpkgs.nixlore.dev>
In-Reply-To: <131821@nixpkgs.nixlore.dev>
References: <131821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131821#issuecomment-888601871
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's sufficient justification for backporting. Firstly many projects don't hit 1.0 for many _many_ years, and by this logic anyone using a 0.x version of something should expect it to be switched out from under their feet at any moment (I guarantee that you depend on the stability of a 0.x package somewhere in your stack). Furthermore a package not having stated support for a version doesn't mean we can't/shouldn't distribute it. _If_ there is a grave bug or security issue, then we can worry about that when the time comes on a case-by-case basis. FWIW most projects don't have _any_ stated support for any version (possibly not even the latest), which would mean we should be just continually bumping 90% of packages. And then stable would be the same thing as unstable.
