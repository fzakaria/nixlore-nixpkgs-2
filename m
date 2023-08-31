From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wleave: init at 0.3.0
Date: Thu, 31 Aug 2023 05:32:03 +0000
Message-ID: <251072.rc1311112289@nixpkgs.nixlore.dev>
In-Reply-To: <251072.patch.78f222eafa6b@nixpkgs.nixlore.dev>
References: <251072@nixpkgs.nixlore.dev> <251072.patch.78f222eafa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251072#discussion_r1311112289
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wleave/default.nix b/pkgs/tools/wayland/wleave/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      --zsh <(cat completions/_wleave)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Wayland-native logout script written in GTK3";
> +    homepage = "https://github.com/AMNatty/wleave";
> +    license = licenses.mit;
> +    mainProgram = pname;

IMO this makes `grep`ing easy:

```suggestion
    mainProgram = "wleave";
```
