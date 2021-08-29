From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 12:39:36 +0000
Message-ID: <136095.rc698009562@nixpkgs.nixlore.dev>
In-Reply-To: <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698009562
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    install -D lite-xl/bin/lite-xl $out/bin/lite-xl
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight text editor written in Lua";
> +    homepage = "https://github.com/lite-xl/lite-xl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ boppy ];

```suggestion
    maintainers = with maintainers; [ boppyt ];
```
