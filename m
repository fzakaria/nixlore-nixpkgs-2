From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: modules using type = pkgs.formats.<foo> have odd type descriptions
Date: Sat, 25 Feb 2023 08:45:58 +0000
Message-ID: <199863.c1445032378@nixpkgs.nixlore.dev>
In-Reply-To: <199863@nixpkgs.nixlore.dev>
References: <199863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199863#issuecomment-1445032378
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give me an example of what you're supposed to enter there? I'd like to provide:

```
users:
  - name: myUser
    password: $myPasswordHash
```

but I can't figure it out. I tried:
```
        settings = {
            users = {
                name = "myUser";
                password = "$myPasswordHash";
            };
```
but it did not like that.
