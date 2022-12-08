From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: working directory out of memory
Date: Thu, 08 Dec 2022 18:04:48 +0000
Message-ID: <204503.c1343101114@nixpkgs.nixlore.dev>
In-Reply-To: <204503@nixpkgs.nixlore.dev>
References: <204503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204503#issuecomment-1343101114
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may pass an arbitrary path to the `--work` options of the configuration script. Our module currently always uses the runtime directory systemd assigns to the service.
