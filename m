From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:52:23 +0000
Message-ID: <144141.c959528656@nixpkgs.nixlore.dev>
In-Reply-To: <144141@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#issuecomment-959528656
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742033328

Yeah, we can't rely on all tags having releases

https://gitlab.freedesktop.org/glvnd/libglvnd/-/releases/v1.3.2 is the latest tag with a release

Also I guess adding this as default to all sources means even if we manually set the changelog in the package meta, maybe to a `CHANGELOG.md` or w/e the src's `changelog` value will be completely wrong

Maybe it should be called release or releasePage? but then it'd be `changelog = src.meta.release` which I guess isn't too bad
