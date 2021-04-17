From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: fails to start on aarch64
Date: Sat, 17 Apr 2021 12:40:20 +0000
Message-ID: <119687.c821816608@nixpkgs.nixlore.dev>
In-Reply-To: <119687@nixpkgs.nixlore.dev>
References: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687#issuecomment-821816608
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A guess is that [this folder](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/n8n.nix#L45) is owned by the wrong user.
