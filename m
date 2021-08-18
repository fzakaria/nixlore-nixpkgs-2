From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib: 1.1 -> 1.2
Date: Wed, 18 Aug 2021 14:21:23 +0000
Message-ID: <134429.c901157044@nixpkgs.nixlore.dev>
In-Reply-To: <134429@nixpkgs.nixlore.dev>
References: <134429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134429#issuecomment-901157044
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134429` at d8b74393 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages failed to build:

- arcan.arcan <https://gist.github.com/ab625818560e6bab9efc7e8e942e1c8b>
- arcan.arcan-wrapped <https://gist.github.com/2a12e73bfb1206f0277086f00f721551>
- arcan.durden-wrapped <https://gist.github.com/de32be80473dcff74c3a8bc49fa80737>
- espeak <https://gist.github.com/f893752a5cd34fb3cda7c3a923ff41d7> (arcan.espeak ,espeak-ng)
- arcan.everyone-wrapped <https://gist.github.com/5272322d95b10417995ed8e07568710f>
- arcan.pipeworld-wrapped <https://gist.github.com/72b17cb3da896f0cc6cf4f632965a5e3>
- arcan.prio-wrapped <https://gist.github.com/84a34cf0bf5dd045d803fb84f7cfd18f>
- arcan.xarcan <https://gist.github.com/82072017e2a49e163a5ef0063cacce5f>
- chromium <https://gist.github.com/a71d09624055047880a667c4c669422a>
- dasher <https://gist.github.com/86a60e3b741c917fdfdd3f0c661da718>
- direwolf <https://gist.github.com/a3826c400879e62eac61d3a1333c1f59>
- fast-cli <https://gist.github.com/37216118b4eb3c69c0dd23c637064028>
- orca <https://gist.github.com/2001a361c04b557d946ee3a8f932230e> (gnome.orca)
- google-chrome <https://gist.github.com/1e59f0c225dc0b0aae501975a6a4a716>
- google-chrome-beta <https://gist.github.com/534e184137001bd7fdf21bb8a790bf7c>
- google-chrome-dev <https://gist.github.com/c5755695ea35bfb53a9f25f3fecc153f>
- gruut <https://gist.github.com/a4226eac55566efdfaa2381c4c4b166f> (python39Packages.gruut)
- gruut-ipa <https://gist.github.com/f4ed1aab148f7d60c790d7558a8f46c3> (python39Packages.gruut-ipa)
- pantheon.elementary-session-settings <https://gist.github.com/46251d97c8478fc4635fa2d5c3ced57a>
- pcaudiolib <https://gist.github.com/4f5b9fd439501139a38bd114f4b44a69>
- puppeteer-cli <https://gist.github.com/3ae7ee64643bf4f28dd3533a2506f829>
- python38Packages.gruut <https://gist.github.com/7e50241dea28f3ecf554c6d367d0659a>
- python38Packages.gruut-ipa <https://gist.github.com/14bed31ee42507fa284af7d67e92ace5>
- python38Packages.phonemizer <https://gist.github.com/fd8ec84a33f39da094422d74be5d19af>
- python39Packages.phonemizer <https://gist.github.com/dcab808dfacba2e765566dc8dbceb70a>
- speechd <https://gist.github.com/85b47d842163e7312abcf718563fbfbf>
- ungoogled-chromium <https://gist.github.com/f66d2d71e47185f33d3a0d5799ed32b2>

  1 package skipped due to time constraints:

- tts

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/pcaudiolib/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
