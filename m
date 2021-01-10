From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Sun, 10 Jan 2021 19:01:46 +0000
Message-ID: <108334.c757526221@nixpkgs.nixlore.dev>
In-Reply-To: <108334@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#issuecomment-757526221
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not look to me that you can just drop "enableSystemd" option:

````
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-108334-1]$ find ./results/laminar/|grep service
./results/laminar/lib/systemd/system/laminar.service
````
