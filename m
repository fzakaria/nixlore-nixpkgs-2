From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Tue, 16 Jul 2024 15:25:56 +0000
Message-ID: <253034.rc1679623624@nixpkgs.nixlore.dev>
In-Reply-To: <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1679623624
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://dungeondraft.net/";
> +    description = "A mapmaking tool for Tabletop Roleplaying Games, designed for battlemap scale";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ jsusk ];

```suggestion
    maintainers = with lib.maintainers; [ jsusk ];
```
