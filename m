From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-acf: init at 0.1.0
Date: Thu, 16 Sep 2021 02:46:15 +0000
Message-ID: <135839.rc709710397@nixpkgs.nixlore.dev>
In-Reply-To: <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
References: <135839@nixpkgs.nixlore.dev> <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135839#discussion_r709710397
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steam-acf/default.nix b/pkgs/tools/games/steam-acf/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # Requires network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Tool to convert Steam .acf files to JSON.";
> +    homepage = "https://github.com/chisui/acf";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chisui ];

```suggestion
    maintainers = with maintainers; [ chisui ];
    mainProgram = "acf";
```
