From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Mon, 17 Oct 2022 07:52:58 +0000
Message-ID: <162686.c1280437371@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-1280437371
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the culprit is the following:

https://github.com/NixOS/nixpkgs/blob/50add64e1d90ad9bda1ebcf11dd45ea3993a1e32/nixos/modules/virtualisation/container-config.nix#L7

https://github.com/NixOS/nixpkgs/blob/50add64e1d90ad9bda1ebcf11dd45ea3993a1e32/nixos/modules/virtualisation/container-config.nix#L14
