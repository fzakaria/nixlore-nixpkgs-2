From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: have per-user groups instead of common 'users' group
Date: Sat, 31 Jan 2026 13:47:36 +0000
Message-ID: <198296.c3828558668@nixpkgs.nixlore.dev>
In-Reply-To: <198296@nixpkgs.nixlore.dev>
References: <198296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198296#issuecomment-3828558668
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that turning on userborn with
> 
> `services.userborn.enable = true; `
> 
> would provide this feature; there is a bug - [#408507](https://github.com/NixOS/nixpkgs/issues/408507) - and it's experimental but it's documented here https://nixos.org/manual/nixos/stable/#sec-userborn

I also noticed that userborn breaks podman
