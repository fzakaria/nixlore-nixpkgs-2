From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using both virtualisation.docker.rootless.enable and virtualisation.docker.enableNvidia fails
Date: Thu, 30 Mar 2023 07:34:41 +0000
Message-ID: <223538.c1489833305@nixpkgs.nixlore.dev>
In-Reply-To: <223538@nixpkgs.nixlore.dev>
References: <223538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223538#issuecomment-1489833305
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @GTrunSec, the build succeeds after an update of the `flake.lock` file but I still get the same results (`docker run --runtime=nvidia --rm nvidia/cuda:10.0-base nvidia-smi` fails without `sudo`).

If you want to have an insight of what I have done, you can look at the [`docker-nvidia-support` branch of my repo](https://github.com/gautaz/phoenix/tree/docker-nvidia-support), I am testing on the workstation named `dante`.
