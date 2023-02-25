From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: modules using type = pkgs.formats.<foo> have odd type descriptions
Date: Sat, 25 Feb 2023 15:23:18 +0000
Message-ID: <199863.c1445141442@nixpkgs.nixlore.dev>
In-Reply-To: <199863@nixpkgs.nixlore.dev>
References: <199863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199863#issuecomment-1445141442
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sjau: The dash indicates a list element, and your Nix value is an attrset. Try this:

Yeah, this works, just used:
```
        settings = {
            bind_port = 3000;
            users = [ {
                name = "myUser";
                password = "$myHashedPassword";
            } ];
        };
```
