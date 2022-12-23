From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Fri, 23 Dec 2022 21:01:24 +0000
Message-ID: <121286.c1364332185@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-1364332185
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be enough to just add a password option directly? Passwords in nixos config can already be protected by using one of the [secret management schemas](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes). This way the password obstruction/storage would be done on another layer and the config can be kept password-management-agnostic.
