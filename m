From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 4.5.3 -> 4.6.0
Date: Sat, 30 Jan 2021 17:28:51 +0000
Message-ID: <111048.c770247800@nixpkgs.nixlore.dev>
In-Reply-To: <111048@nixpkgs.nixlore.dev>
References: <111048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111048#issuecomment-770247800
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 111048` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-ndi
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/pr-111048/build.nix
error: --- Error --- nix-daemon
builder for '/nix/store/gayzs8kzhml5bj0j658c19601dyj7nlh-InstallNDISDK_v4_Linux.tar.gz.drv' failed with exit code 1; last 10 log lines:

    https://ndi.tv/sdk/

  Once you have downloaded the file, please use the following command and
  re-run the installation:

    $ nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz

  ***
error: --- Error ----------------------------------------------------------------------------------------- nix
path '/nix/store/zanmk2lpflf2agp2h1r0qcz369m6iwa8-InstallNDISDK_v4_Linux.tar.gz' is not valid
```
