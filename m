From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Tue, 21 Mar 2023 10:36:38 +0000
Message-ID: <221707.c1477606226@nixpkgs.nixlore.dev>
In-Reply-To: <221707@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#issuecomment-1477606226
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke `unstable-small` channel by https://hydra.nixos.org/build/213428624
```
checking whether CONFIG_MODULES is defined... no
configure: error: 
                *** This kernel does not include the required loadable module
                *** support!
```
