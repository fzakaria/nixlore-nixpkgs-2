From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Fri, 11 Dec 2020 05:41:35 +0000
Message-ID: <106625.c742983188@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-742983188
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be used for automatic remove aliases:

```
$ git diff HEAD..f49f00d152e204f559a6ebf29ec853cfde2d2105 pkgs/top-level/all-packages.nix | grep '^+.*= .*callPackage' | awk '{print $2}'
```

```
mht2htm
pbpst
bareos
ori
flashtool
gnokii
i-score
kippo
mbox
meo
namazu
openmvs
openmodelica
screencloud
tlspool
chaps
aliceml
hhvm
metaocaml_3_09
love_0_9
nix-exec
proglodyte-wasm
betaflight
inav
fedpkg
jamomacore
pants
gnutls-kdh
gtkmathview
gdata-sharp
ilixi
qxt
myserver
openfire
ofp
lobster-two
qmc2
r3rs
avxsynth
bitkeeper
clfswm
foo-yc20
photivo
mi2ly
monodevelop
natron
notbit
beret
hawkthorne
privateer
alliance
ncbi_tools
plm
hol
jonprl
lean2
opensmt
otter
openspace
fakenes
imatix_gsl
```
