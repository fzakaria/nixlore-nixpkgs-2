From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: 1.5.0 -> 1.7.0
Date: Sun, 25 Apr 2021 22:45:05 +0000
Message-ID: <120652.c826401968@nixpkgs.nixlore.dev>
In-Reply-To: <120652@nixpkgs.nixlore.dev>
References: <120652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120652#issuecomment-826401968
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120652` at 685e424c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  479 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- atom-beta
- autotrace
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- dockbarx
- ...

  12 packages failed to build:

- cargo <https://gist.github.com/2652919bd175cda5ff3786f3d5bda85c>
- git <https://gist.github.com/3e9392860e60f492d6b1748530cb4008>
- librsvg <https://gist.github.com/ef538f7e9778227a06b6b43667fecf1f> (gnome3.librsvg)
- iconnamingutils <https://gist.github.com/9373c78015f8e58258423740f3a7fcbd>
- libfido2 <https://gist.github.com/a9b8c58fb8469ec62f6823525de03b8d>
- openssh <https://gist.github.com/6986d540ab1acab925f2079d4c3ad36d>
- python38Packages.GitPython <https://gist.github.com/98cc7d167f5e780fc7d8e54076370877>
- python38Packages.dateparser <https://gist.github.com/174117b9ad7829cb04f79bf9eef81587>
- python38Packages.pytest-fixture-config <https://gist.github.com/6ac0253d195e3a7350bfaecf1dc23e48>
- python38Packages.setuptools-git <https://gist.github.com/791cf2367c1a7fafdf07ddf10c215158>
- python39Packages.setuptools-git <https://gist.github.com/e8ba8caf936de8927914182e8949509b>
- rdocker <https://gist.github.com/efe0e85103c9925f630d6092614ec97e>

  5246 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- Sylk
- _1password-gui
- abcl
- abiword
- accountsservice
- ...

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libfido2/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120652` at 685e424c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  556 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- autotrace
- bareos
- belle-sip
- betaflight-configurator
- bless
- bonfire
- ...

  66 packages failed to build:

- autossh <https://gist.github.com/e100e532905ad25ba3d48b7d67601851>
- backintime-common <https://gist.github.com/d1ecefbbb5fab04473d9b10998aea3bb>
- breezy <https://gist.github.com/40b826de2fd9a03b7236e539757d2d79> (python38Packages.breezy)
- bup <https://gist.github.com/28cf67f8dd298d79f904697ff5add74e>
- cargo <https://gist.github.com/152885cccc160af78b16563411f0a4da>
- diskrsync <https://gist.github.com/6e4219dd79f10e893c9d5dda227e789e>
- djvulibre <https://gist.github.com/62729f3d19407bf824c2655274847b2a>
- git <https://gist.github.com/32dea85c1314e07d387edcbd08f2ff95>
- gnome3.defaultIconTheme <https://gist.github.com/846d4ee624daf609f93a9378c9deeab6> (gnome3.adwaita-icon-theme)
- gnome3.gnome-bluetooth <https://gist.github.com/33485ba3bd0deb1bc3f2763e06f5a444>
- gnome3.gnome-session-ctl <https://gist.github.com/ba265993f4c90d89c444ac2776be218c>
- libgnomekbd <https://gist.github.com/11fa9d3400c8846603d3cee6f116e3ba> (gnome3.libgnomekbd)
- librsvg <https://gist.github.com/025f6ed5800c4a613cc3a24a43f49c81> (gnome3.librsvg)
- gnome3.zenity <https://gist.github.com/71c2a8116d5a3f4b3f7aba63a6f3b5c7>
- gst_all_1.gst-plugins-bad <https://gist.github.com/39b024ed4be6e94d8d27dcd9ceea89c7>
- ham <https://gist.github.com/edd64c799f154bb39832722a8e531680> (perl532Packages.ham)
- hss <https://gist.github.com/112d8926b8ca8a513ca62b4029ce4506>
- iconnamingutils <https://gist.github.com/cfcc87038efeffe79e762e3b817142ef>
- libfido2 <https://gist.github.com/4b7b6fdd898f538e8aea65c0fbc0be9b>
- openssh <https://gist.github.com/c845f003e8e34de0b8c37dee7a6e967b>
- pam_u2f <https://gist.github.com/f63441196e762ab5fed5eb1182d0e1e8>
- perl530Packages.NetSCP <https://gist.github.com/e53374d3a543b31e255e4212924a3420>
- perl530Packages.NetSFTPForeign <https://gist.github.com/f6f6ffbf1b5f70c222e2a163b727589a>
- perl530Packages.NetSSH <https://gist.github.com/94ba0dc6e9672323181474e4825cd3e9>
- perl530Packages.ham <https://gist.github.com/e1f6bd4a56ffe4ec9b9f3ef19ac54014>
- perl532Packages.NetSCP <https://gist.github.com/b28e178f510eb23626a9b7ce5bc397ac>
- perl532Packages.NetSFTPForeign <https://gist.github.com/7b50c6afa63e1c29dc5ce426a834d5c3>
- perl532Packages.NetSSH <https://gist.github.com/137ba849ae37a40d5fe0f1f62c65ff72>
- pssh <https://gist.github.com/a3bd6e61570eaa6285f23e4dacba5076>
- python38Packages.GitPython <https://gist.github.com/2b0f4fecbc5fb7061340a49dd747dff1>
- python38Packages.arrow <https://gist.github.com/933abc55c37251ca387171078ed0ffb9>
- python38Packages.brotlipy <https://gist.github.com/8ff307476976183472abadcf48b9cba4>
- python38Packages.construct <https://gist.github.com/40d7a660556ee084b7c6b5e66fed8a6b>
- python38Packages.cryptography <https://gist.github.com/c8f5b1c4650d51da78e6a5e603312b76>
- python38Packages.dateparser <https://gist.github.com/3708c4ef8322056e3a6b5192cea48836>
- python38Packages.dulwich <https://gist.github.com/02bfeab3dd13afa4e407b0581194c293>
- python38Packages.fonttools <https://gist.github.com/f57c9bf502bf0bf79af019703226e021>
- python38Packages.fs <https://gist.github.com/76d39eb0d0514e3fbabd2cca5dd1087f>
- python38Packages.jeepney <https://gist.github.com/38bbee9c1512dd8a6a6280a56804010a>
- python38Packages.keyring <https://gist.github.com/eb033f06ac73ef010a5c03fc06d66b75>
- python38Packages.launchpadlib <https://gist.github.com/521c8c0e998ccffce79303246c7c66fa>
- python38Packages.lazr-restfulclient <https://gist.github.com/2f110404908e28d34e59cae3cfceebd2>
- python38Packages.mpi4py <https://gist.github.com/8083d8a87993e0d7204a92af424487bf>
- python38Packages.oauthlib <https://gist.github.com/f4a78b5ba363b70bb3ee1ceb9967d9cb>
- python38Packages.pyftpdlib <https://gist.github.com/c082524a251972dc3866b6df3142c10a>
- python38Packages.pyjwt <https://gist.github.com/87022e363e09b338752f1f8155ed4152>
- python38Packages.pyopenssl <https://gist.github.com/eeac70270c10e635a2bacf753ae40d9a>
- python38Packages.secretstorage <https://gist.github.com/60b8cd3af55d7ba720f490a07f9a8c69>
- python38Packages.service-identity <https://gist.github.com/e0b3ae790a079cc157dcdb85f94962c3>
- python38Packages.trio <https://gist.github.com/2497ae67da2780e2746dca65779d5abd>
- python38Packages.trustme <https://gist.github.com/4ae4213b7406862124fbd1c443427865>
- python39Packages.cryptography <https://gist.github.com/82a7933615a0ff242ec6dfe005bb2769>
- python39Packages.mpi4py <https://gist.github.com/3a8fcd1fdd681f3aa5d8908b03627564>
- python39Packages.pyopenssl <https://gist.github.com/70d57afc6c6b4eb406e061321ed0b4e9>
- rdocker <https://gist.github.com/41219c00233face7fd6a37ace08d6a7d>
- rsnapshot <https://gist.github.com/b7788570338741e99e734a74a4c860a1>
- rust-cbindgen <https://gist.github.com/d756a93351119f018f1e77b5262818b4>
- sanoid <https://gist.github.com/ecb96232ca4981736d0a83a75518b88d>
- ssh-askpass-fullscreen <https://gist.github.com/9bede28dfe2259850a7973f41b593d88>
- ssh-copy-id <https://gist.github.com/ea8771d50bdf5a09d8fa3fe6fce3df72>
- ssh-ident <https://gist.github.com/0088b9165c70d22fa4d9afcaebca5c58>
- sshfs <https://gist.github.com/8862e73675523c735b6311870849798d> (sshfs-fuse)
- sshlatex <https://gist.github.com/dcf02784262e1b042b7f6e7b7031d5c7>
- sshuttle <https://gist.github.com/9784d3e74f2a629a465bafd9cbf963f4>
- top-git <https://gist.github.com/afa7a44004a3a9bbafd5634c424da884>
- x2goserver <https://gist.github.com/99d350e26b9b484c52527c1606bca813>

  4482 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- abcl
- abiword
- accountsservice
- acd-cli
- acsccid
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
