From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: deprecate useHardenedMalloc
Date: Wed, 09 Aug 2023 20:55:29 +0000
Message-ID: <248040.c1672136465@nixpkgs.nixlore.dev>
In-Reply-To: <248040@nixpkgs.nixlore.dev>
References: <248040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248040#issuecomment-1672136465
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last time I was involved in a deprecation process, it was not backported. However that was not for a fix of functionality, unlike in this case. So maybe it is allowed to backport the deprecation in this case (but not the feature removal/breaking change)?

If it's possible I'd like to backport the change of the default as well as the deprecation warning, since Tor Browser really shouldn't be used with hardenedmalloc imo. In that case there would also be no need for a release notes entry since it affects the current release.
