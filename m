From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.8.0 -> 8.9.1
Date: Tue, 15 Nov 2022 13:06:28 +0000
Message-ID: <190397.c1315285679@nixpkgs.nixlore.dev>
In-Reply-To: <190397@nixpkgs.nixlore.dev>
References: <190397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190397#issuecomment-1315285679
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's a new release [8.10.0](https://help.gitkraken.com/gitkraken-client/current/#version-8-10-0) with `Electron 17` but I can't get it to run. Not sure what needs to be changed to make it work.
> > ```diff
> > diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> > index 3dea75cc622..1cd5a967b40 100644
> > --- a/pkgs/applications/version-management/gitkraken/default.nix
> > +++ b/pkgs/applications/version-management/gitkraken/default.nix
> > @@ -10,24 +10,24 @@ with lib;
> >  
> >  let
> >    pname = "gitkraken";
> > -  version = "8.8.0";
> > +  version = "8.10.0";
> >  
> >    throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
> >  
> >    srcs = {
> >      x86_64-linux = fetchzip {
> >        url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
> > -      sha256 = "sha256-F/uqV6CL/zFERS6nKVD8kEqCZQ2O9AGGzU5uCJ94qwk=";
> > +      sha256 = "sha256-919cvj0Xz3PvDqh5I4GhKvZVkM4m+8J9F1Rb7R+0WLo=";
> >      };
> >  
> >      x86_64-darwin = fetchzip {
> >        url = "https://release.axocdn.com/darwin/GitKraken-v${version}.zip";
> > -      sha256 = "sha256-TWkwN39SxPRvUUjAPSBxv4octWasjRiA91FNCWRya44=";
> > +      sha256 = "sha256-AGATWPVZxc3WKPMJRHpuFH/LP16CmdcxjGr/MxctIvM=";
> >      };
> >  
> >      aarch64-darwin = fetchzip {
> >        url = "https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip";
> > -      sha256 = "sha256-drAj0t8BRUETQ6mZPdHXgkuFAKeYsGLE8oLtf/imHk4=";
> > +      sha256 = "sha256-uInhcSYd1KXoeaok8NPcRA5CzvVJGV2c81tVXUeYTDo=";
> >      };
> >    };
> > ```
> 
> Should an issue be made for this?

Sure
