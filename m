From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:08:48 +0000
Message-ID: <127736.c866556621@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866556621
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get a different error, so I guess it was the right call
Here is the next error
```
[' -e '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' ']'
+ local hostOffsetNext=-2
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local mapOffsetResult=
+ local relHostOffset=
+ continue
+ local files=propagatedBuildDepFiles
+ eval 'pkgsBuildHost+=("$pkg")'
+ mapOffset -1
+ local files=propagatedHostDepFiles
+ mapOffset 0
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ mapOffsetResult=-1
+ local hostOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ pkgsBuildHost+=( '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' )
+ '[' -e '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' ']'
+ local mapOffsetResult=
+ local relHostOffset=
+ local files=propagatedBuildDepFiles
+ local -r inputOffset=-1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-2
+ mapOffsetResult=-2
+ local hostOffsetNext=-2
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ continue
+ local files=propagatedHostDepFiles
+ mapOffset 0
+ local relTargetOffset=
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ mapOffset -1
+ local -r inputOffset=-1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-2
+ mapOffsetResult=-2
+ local hostOffsetNext=-2
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ mapOffsetResult=-1
+ local fileRef='propagatedHostDepFiles[0]'
+ local file=propagated-host-host-deps
+ unset -v fileRef
+ mapOffset 0
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ local hostOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local relTargetOffset=
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[0]'
+ local file=propagated-host-host-deps
+ unset -v fileRef
+ mapOffsetResult=-1
+ mapOffset 0
+ local targetOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local -r inputOffset=0
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[1]'
+ local file=propagated-build-inputs
+ continue
+ local files=propagatedHostDepFiles
+ mapOffset 0
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ mapOffsetResult=-1
+ local targetOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ local -r outputOffset=-1
+ continue
+ unset -v fileRef
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local targetOffsetNext=0
+ mapOffsetResult=-1
+ local hostOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local relTargetOffset=
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[0]'
+ local file=propagated-host-host-deps
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[1]'
+ local file=propagated-build-inputs
+ unset -v fileRef
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ findInputs '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' -1 0
+ local -r pkg='/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin'
+ local -r hostOffset=-1
+ local -r targetOffset=0
+ (( "$hostOffset" <= "$targetOffset" ))
+ local varVar=pkgBuildAccumVars
+ local varRef='pkgBuildAccumVars[1]'
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ unset -v fileRef
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local var=pkgsBuildHost
+ unset -v varVar varRef
+ local files=propagatedTargetDepFiles
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ mapOffset 0
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ local targetOffsetNext=0
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ local files=propagatedTargetDepFiles
+ local varSlice='pkgsBuildHost[*]'
+ unset -v varSlice
+ eval 'pkgsBuildHost+=("$pkg")'
+ mapOffsetResult=-1
+ mapOffsetResult=0
+ local hostOffsetNext=0
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local relTargetOffset=
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local targetOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[1]'
+ local file=propagated-build-inputs
+ unset -v fileRef
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local hostOffsetNext=0
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local relTargetOffset=
+ pkgsBuildHost+=( '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' )
+ '[' -e '/nix/store/nr1ii2ss7fdp326ypqdlmndc3bq49mc4-xz-5.2.5-bin' ']'
+ local mapOffsetResult=
+ local relHostOffset=
+ local files=propagatedBuildDepFiles
+ mapOffset -1
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ mapOffset 1
+ local fileRef='propagatedTargetDepFiles[0]'
+ local file=propagated-target-target-deps
+ unset -v fileRef
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ local -r inputOffset=-1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ local -r outputOffset=-2
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ mapOffsetResult=0
+ local targetOffsetNext=0
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedTargetDepFiles[0]'
+ local file=propagated-target-target-deps
+ mapOffsetResult=-2
+ local hostOffsetNext=-2
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ continue
+ local files=propagatedHostDepFiles
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local targetOffsetNext=0
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ findInputs '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh' -1 0
+ local files=propagatedTargetDepFiles
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local hostOffsetNext=0
+ unset -v fileRef
+ mapOffset 1
+ local -r inputOffset=1
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=0
+ mapOffsetResult=0
+ local targetOffsetNext=0
+ mapOffset 0
+ local -r inputOffset=0
+ (( "$inputOffset" <= 0 ))
+ local -r outputOffset=-1
+ mapOffsetResult=-1
+ local hostOffsetNext=-1
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ local relTargetOffset=
+ local -r pkg='/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh'
+ [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]]
+ [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]]
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local -r hostOffset=-1
+ local -r targetOffset=0
+ (( "$hostOffset" <= "$targetOffset" ))
+ local varVar=pkgBuildAccumVars
+ local relTargetOffset=
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ continue
+ [[ -f "$pkg/nix-support/$file" ]]
+ continue
+ findInputs '/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh' -1 0
+ continue
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local fileRef='propagatedHostDepFiles[0]'
+ local file=propagated-host-host-deps
+ local varRef='pkgBuildAccumVars[1]'
+ local var=pkgsBuildHost
+ (( "$relHostOffset" <= "$relTargetOffset" ))
+ local -r pkg='/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh'
+ unset -v fileRef
+ unset -v varVar varRef
+ local fileRef='propagatedTargetDepFiles[0]'
+ local file=propagated-target-target-deps
+ local -r hostOffset=-1
+ local -r targetOffset=0
+ mapOffset 0
+ local -r inputOffset=0
+ local varSlice='pkgsBuildHost[*]'
      case "${!varSlice-}" in
           ^
/nix/store/4sc142mdwjahf3qg06a0zs8rcvh9rppd-bootstrap-stage3-stdenv-darwin/setup:384: fatal: This word should yield a string, but it contains an array
```
