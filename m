From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Tue, 12 Jul 2022 16:45:02 +0000
Message-ID: <181180.c1182002200@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1182002200
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is also missing an update to fallback paths.
> 
> That one is from `maintainers/upload-release.pl`, normally @edolstra would fix that after version bumps.

That approach has usually means we forget to bump fallback paths for a long time, which is annoying for non-NixOS users as it means `nix upgrade-nix` doesn't work.

I'd like to see us including the fallback paths whenever we do version bumps. @edolstra should be able to help here.
