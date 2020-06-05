From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawPlugins: init
Date: Fri, 05 Jun 2020 17:08:02 +0000
Message-ID: <89547.c639637453@nixpkgs.nixlore.dev>
In-Reply-To: <89547@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547#issuecomment-639637453
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


OK, here we go:

These have LV2 plugins, though in some cases they are also hosts and often they also have other formats.

```
artyFX
bjumblr
bsequencer
bshapr
bslizr
calf
distrho
dragonfly-reverb
drumgizmo
drumkv1
ensemble-chorus
eq10q
fmsynth
fomp
foo-yc20
guitarix
helm
hybridreverb2
infamousPlugins
ingen
linuxsampler
lsp-plugins
mod-distortion
ninjas2
noise-repellent
qmidiarp
samplv2
setbfree
sfizz
sorcer
spectmorph
speech-denoiser
stone-phaser
string-machine
synthv1
tambura
wolf-shaper
x42-avldrums
x42-gmsynth
x42-plugins
yoshimi
zam-plugins
```

These have ladspa plugins:
```
AMB-plugins
FIL-plugins
caps
cmt
csa
distrho
jamin
ladspaPlugins
lsp-plugins
nova-filters
zam-plugins
```

These have dssi:
```
wolf-shaper
xsynth_dssi 

```

These have vst and or lxvst:
```
lsp-plugins
ninjas2
wolf-shaper
zam-plugins
```

There are also a couple of plugins in the pipeline:
https://github.com/NixOS/nixpkgs/pull/82308
https://github.com/NixOS/nixpkgs/pull/82442
https://github.com/NixOS/nixpkgs/pull/82642
https://github.com/NixOS/nixpkgs/pull/82652
https://github.com/NixOS/nixpkgs/pull/82835
https://github.com/NixOS/nixpkgs/pull/83579
https://github.com/NixOS/nixpkgs/pull/85496
https://github.com/NixOS/nixpkgs/pull/85776
https://github.com/NixOS/nixpkgs/pull/88898
https://github.com/NixOS/nixpkgs/pull/88899
https://github.com/NixOS/nixpkgs/pull/89171


> But, before I make any further changes, I am going to wait a bit for more feedback.

Makes sense.

> Maybe a naming scheme would be sufficient, considering a subset is a bit more of a hassle to override.

I didn't know that.
I want/need to override some plugins sometimes, so that makes me strongly prefer a naming scheme.
Are there any significant downsides?
