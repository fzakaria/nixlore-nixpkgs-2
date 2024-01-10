From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Wed, 10 Jan 2024 17:23:36 +0000
Message-ID: <207895.c1885284970@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1885284970
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh true, I completely forgot. I don't even use that anymore.

This is what I currently have in my configuration

```nix
environment.etc."pipewire/pipewire.conf.d/99-no-bell.conf".text = ''{"context.properties": {"module.x11.bell": false}}'';
```
