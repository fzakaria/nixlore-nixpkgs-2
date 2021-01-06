From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Wed, 06 Jan 2021 13:48:11 +0000
Message-ID: <91825.r562712916@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#pullrequestreview-562712916
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i'm very new to all this. i've changed the `~/.cache/nixpkgs-review/pr-91825/build.nix` file, but with my requested changes, it fails to build, and i don't know how to extract more information about the actual error:

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alendvai/.cache/nixpkgs-review/pr-91825/build.nix
builder for '/nix/store/dkxm5g3fb9pdfvmlcy1s22p8y8326q6a-bee-0.4.1.drv' failed with exit code 1; last 10 log lines:
  github.com/pelletier/go-toml
  github.com/spf13/afero/mem
  github.com/spf13/afero
  github.com/spf13/cast
  github.com/spf13/jwalterweatherman
  github.com/subosito/gotenv
  gopkg.in/ini.v1
  gopkg.in/yaml.v2
  github.com/spf13/viper
  golang.org/x/crypto/ssh/terminal
cannot build derivation '/nix/store/3s49s30yn4kgka6fishzhjb2s2lhls3b-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/3s49s30yn4kgka6fishzhjb2s2lhls3b-env.drv' failed
```
