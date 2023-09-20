From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: no path-guided lighting support
Date: Wed, 20 Sep 2023 08:43:49 +0000
Message-ID: <249910.c1727251738@nixpkgs.nixlore.dev>
In-Reply-To: <249910@nixpkgs.nixlore.dev>
References: <249910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249910#issuecomment-1727251738
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, after some quick digging, it looks like the path guiding is done by [OpenPGL](https://github.com/OpenPathGuidingLibrary/openpgl) - which, as far as I know, currently doesn't exist on nixpkgs.
