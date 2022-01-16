From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sun, 16 Jan 2022 01:59:37 +0000
Message-ID: <154155.rc785380903@nixpkgs.nixlore.dev>
In-Reply-To: <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785380903
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/yex-lang/default.nix b/pkgs/development/interpreters/yex-lang/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoSha256 = "017nszw07gzd2awadasxqyzx4zpb3y6db1zykcixddqxlyg1wwwq";
> +
> +  meta = with lib; {
> +    description = "A cool functional scripting language written in rust.";
> +    homepage = https://github.com/yex-lang/yex-lang;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mateus-cavalcanti ];

```suggestion
    maintainers = with maintainers; [ ];
```

For now edit this line to make ofBorg happy.
