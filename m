From: "holykol" <holykol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing the bind package does not enable `dig` command
Date: Fri, 26 Nov 2021 14:23:41 +0000
Message-ID: <140897.c980012143@nixpkgs.nixlore.dev>
In-Reply-To: <140897@nixpkgs.nixlore.dev>
References: <140897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140897#issuecomment-980012143
X-GitHub-Login: holykol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can also get `dig` from `dnsutils`

`nix-shell -p dnsutils --run dig`
