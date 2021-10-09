From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Sat, 09 Oct 2021 07:39:25 +0000
Message-ID: <103172.c939248806@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-939248806
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started getting something similar to this in Home Manager CI as well:
```
bsdmake: setrlimit: Invalid argument
builder for '/nix/store/kmby1sxg1jjqf57frkp9kl19g4463flh-adv_cmds-119.drv' failed with exit code 2
```
See, e.g., https://github.com/nix-community/home-manager/runs/3843511030
