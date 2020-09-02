From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_3: init at 3
Date: Wed, 02 Sep 2020 12:43:11 +0000
Message-ID: <96604.r480776059@nixpkgs.nixlore.dev>
In-Reply-To: <96604@nixpkgs.nixlore.dev>
References: <96604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96604#pullrequestreview-480776059
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

Sorry for the delay for this review (I am currently in holiday, mostly AFK).

Overall, I am OK with the PR. Just the GIS support is not valid as is, the patch used to indicate where to find libgdal / libgeos is not valid anymore for django-3 branch.

I gave you a patch that can be used instead.

Also there seems to be merge conflicts in `pkgs/top-level/python-packages.nix`. This PR should probably be rebased to master.
