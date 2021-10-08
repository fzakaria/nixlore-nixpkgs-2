From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack fails to build on Big Sur
Date: Fri, 08 Oct 2021 07:26:26 +0000
Message-ID: <123440.c938409870@nixpkgs.nixlore.dev>
In-Reply-To: <123440@nixpkgs.nixlore.dev>
References: <123440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123440#issuecomment-938409870
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiles and runs fine for me on `aarch64-darwin`

```
$ nix-build -A slack
these derivations will be built:
  /nix/store/rk8c93sqmpr9w8w733d3n8n682wj65gy-Slack-4.20.0-macOS.dmg.drv
  /nix/store/45dxs5yvqxzjc0n0mx3km3bdjznbzn8g-slack-4.20.0.drv
these paths will be fetched (0.06 MiB download, 0.33 MiB unpacked):
  /nix/store/5hd22qq2aqbrjzy6vgiykdnc3r482nzn-lzfse-1.0
  /nix/store/bmq5kg2xq0vyxfkavywxygm4sdjic7lf-undmg-1.1.0
copying path '/nix/store/5hd22qq2aqbrjzy6vgiykdnc3r482nzn-lzfse-1.0' from 'https://cache.nixos.org'...
building '/nix/store/rk8c93sqmpr9w8w733d3n8n682wj65gy-Slack-4.20.0-macOS.dmg.drv'...

trying https://downloads.slack-edge.com/releases/macos/4.20.0/prod/arm64/Slack-4.20.0-macOS.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 81.4M  100 81.4M    0     0  4972k      0  0:00:16  0:00:16 --:--:-- 4650k
copying path '/nix/store/bmq5kg2xq0vyxfkavywxygm4sdjic7lf-undmg-1.1.0' from 'https://cache.nixos.org'...
building '/nix/store/45dxs5yvqxzjc0n0mx3km3bdjznbzn8g-slack-4.20.0.drv'...
unpacking sources
unpacking source archive /nix/store/y0wq0bysbmmb7ax661w9wf2jkgdi970h-Slack-4.20.0-macOS.dmg
source root is Slack.app
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/45z034lfxyv7ik8d145xj5ka9liv4hrp-clang-wrapper-11.1.0/bin/strip
patching script interpreter paths in /nix/store/i1gz6a8k4a493krrfw2j9z7gjcil8kz4-slack-4.20.0
/nix/store/i1gz6a8k4a493krrfw2j9z7gjcil8kz4-slack-4.20.0
```
