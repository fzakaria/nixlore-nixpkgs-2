From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: 2.1.0 -> 2.1.1
Date: Sun, 16 May 2021 11:32:33 +0000
Message-ID: <123224.c841804656@nixpkgs.nixlore.dev>
In-Reply-To: <123224@nixpkgs.nixlore.dev>
References: <123224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123224#issuecomment-841804656
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123224` at 10a5d3f6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  58 packages failed to build:

- aws-sam-cli <https://gist.github.com/0da09132bf0451a0857118f5f825f960>
- coconut <https://gist.github.com/f1080f45cfa1e1d07cc895dbd2953e04> (python38Packages.coconut)
- datasette <https://gist.github.com/17389cf0a04754c6b81dee0745cf58f7> (python38Packages.datasette)
- devpi-client <https://gist.github.com/9cb43df904c8482cdb4087e2184878af>
- devpi-server <https://gist.github.com/35af22764d41f4d76b218939527330ea>
- home-assistant <https://gist.github.com/de59f2a573da573408b55c4768a47f21>
- hovercraft <https://gist.github.com/35241926bb5db541b892143fbb8ca100>
- maestral <https://gist.github.com/2329d75d050ed054312bb8b4240db009> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/5c90263a6eb0305a0a5fd064fd5fa38c>
- markdown-pp <https://gist.github.com/f83040de3b137be22fb7cf2fbed4e567>
- octoprint <https://gist.github.com/cdc8d6b0bd3f50ea51f3fec618da1991>
- pympress <https://gist.github.com/20d85d835711d3188582dc84d73dd337>
- python38Packages.Nikola <https://gist.github.com/7fa7cf604ea0e0f83521f4828c6e8dc6>
- python38Packages.bpython <https://gist.github.com/a7df9cbbe39aebb89b849a11cc6e21b4>
- python38Packages.cornice <https://gist.github.com/20cb869682be208c8982d392a863c5a8>
- python38Packages.deform <https://gist.github.com/ced3f26c45e5f97b5735c9094bb05b0a>
- python38Packages.easywatch <https://gist.github.com/99a67737f12b0915653fc7453ca7e3ef>
- python38Packages.hupper <https://gist.github.com/f7a20b6f3ec97d5d469abd1253d4f424>
- python38Packages.lektor <https://gist.github.com/cfb1e62c26bf2c4efbf8f6c940ee90a1>
- python38Packages.ndjson <https://gist.github.com/e8b82a7f01ff51363d6246c2c6347e48>
- python38Packages.pypugjs <https://gist.github.com/0d50badb1d2a095c93eeb24cd12a243f>
- python38Packages.pyramid <https://gist.github.com/487f53f937855df673844dd6fd5b59b5>
- python38Packages.pyramid_beaker <https://gist.github.com/f23406ef954e0b9c81261511ffa1b856>
- python38Packages.pyramid_chameleon <https://gist.github.com/281699c97cbee563ec9e6af2ffc4af78>
- python38Packages.pyramid_exclog <https://gist.github.com/dfb00a5dda830575539dd53659c487a4>
- python38Packages.pyramid_hawkauth <https://gist.github.com/ff817c9f9e273fa1f0910fa0ab26264c>
- python38Packages.pyramid_jinja2 <https://gist.github.com/3b332c5cb61b99d909656dedad47317c>
- python38Packages.pyramid_mako <https://gist.github.com/c83c798c3089469a5ad2744e4014dbc3>
- python38Packages.pyramid_multiauth <https://gist.github.com/9eb2c2ea214c4b786b6355f5ffe7be5c>
- python38Packages.pytest-watch <https://gist.github.com/c509a5d93db5fa463f906daed5376e6b>
- spyder <https://gist.github.com/5019d4f44a599a6973c02fcefc124b9f> (python38Packages.spyder)
- staticjinja <https://gist.github.com/13e8e696d5972ba51ce5a186e78114ca> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/9a614139722eef1f4bded2e8979bc4ad>
- python39Packages.Nikola <https://gist.github.com/d5fbcdf4685ec707d40f5a8be01873d4>
- python39Packages.bpython <https://gist.github.com/3bb707fd429becf501f18b55ecaf90a3>
- python39Packages.coconut <https://gist.github.com/0451b205c342f6ddaf16af56e7dcb2d1>
- python39Packages.cornice <https://gist.github.com/fe5d7281a532a7b2517c6d0d777cb534>
- python39Packages.datasette <https://gist.github.com/54128d4b70bb27624dcca47763cb747b>
- python39Packages.deform <https://gist.github.com/497b1955dd7d5730368338af3e164634>
- python39Packages.easywatch <https://gist.github.com/d33936499a08bb2a4dbc76a87e59c681>
- python39Packages.hupper <https://gist.github.com/5a071358bcbcdce6f79019a2478a7e3e>
- python39Packages.lektor <https://gist.github.com/d0fae7d3d19d7a19f73efa2fb5d2161e>
- python39Packages.maestral <https://gist.github.com/9a029be0c0734c74b1bf23eee6c49ffe>
- python39Packages.ndjson <https://gist.github.com/addaa3f880eb58291215202c93f6157f>
- python39Packages.pypugjs <https://gist.github.com/89a6be07a9929f04be9789919c06218e>
- python39Packages.pyramid <https://gist.github.com/37d30c4e236f550b6162e3ba001f502a>
- python39Packages.pyramid_beaker <https://gist.github.com/799957a08dd1b8cd33a15fa592e9bcf7>
- python39Packages.pyramid_chameleon <https://gist.github.com/350d1e545fadba33f4468bc0aea85566>
- python39Packages.pyramid_exclog <https://gist.github.com/bdc470c4b19ddc040edaece28b7d7bd7>
- python39Packages.pyramid_hawkauth <https://gist.github.com/607280fbd42cab0d19dc1c2daec6bba6>
- python39Packages.pyramid_jinja2 <https://gist.github.com/b4f297839c3a550747daf761e95872d7>
- python39Packages.pyramid_mako <https://gist.github.com/a8b492762720ed1a47bf3f5ba019f831>
- python39Packages.pyramid_multiauth <https://gist.github.com/3af4d2efe2f0a288a23e357e7bf6f29c>
- python39Packages.pytest-watch <https://gist.github.com/9c3bb91d80a2de1e7f86e435f8186553>
- python39Packages.staticjinja <https://gist.github.com/19ab38b001a7dbc90e3148d89d6ca116>
- python39Packages.watchdog <https://gist.github.com/c581e1e89b10195bc59b6d216ff280de>
- streamlit <https://gist.github.com/ce7ebc23b574b941a6d473fe2ac9c8c2>
- topydo <https://gist.github.com/178180a34d630f4d7624ff5155c12c62>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123224` at 10a5d3f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant
- python38Packages.Nikola <https://gist.github.com/38344d91f81b818af901f3840e57b224>
- python39Packages.Nikola <https://gist.github.com/bacfab2835547dcee281c957eed22f6e>

  61 packages built successfully:

- aws-sam-cli
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- coconut (python38Packages.coconut)
- datasette (python38Packages.datasette)
- devpi-client
- devpi-server
- hovercraft
- maestral (python38Packages.maestral)
- maestral-gui
- markdown-pp
- octoprint
- pympress
- python38Packages.bpython
- python38Packages.cornice
- python38Packages.deform
- python38Packages.easywatch
- python38Packages.hupper
- python38Packages.lektor
- python38Packages.ndjson
- python38Packages.pypugjs
- python38Packages.pyramid
- python38Packages.pyramid_beaker
- python38Packages.pyramid_chameleon
- python38Packages.pyramid_exclog
- python38Packages.pyramid_hawkauth
- python38Packages.pyramid_jinja2
- python38Packages.pyramid_mako
- python38Packages.pyramid_multiauth
- python38Packages.pytest-watch
- spyder (python38Packages.spyder)
- staticjinja (python38Packages.staticjinja)
- python38Packages.watchdog
- python39Packages.bpython
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.coconut
- python39Packages.cornice
- python39Packages.datasette
- python39Packages.deform
- python39Packages.easywatch
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.maestral
- python39Packages.ndjson
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth
- python39Packages.pytest-watch
- python39Packages.staticjinja
- python39Packages.watchdog
- streamlit
- topydo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
