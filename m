From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qc: init at 0.0.4
Date: Tue, 02 May 2023 12:16:59 +0000
Message-ID: <226157.rc1182468893@nixpkgs.nixlore.dev>
In-Reply-To: <226157.patch.bae70c172d95@nixpkgs.nixlore.dev>
References: <226157@nixpkgs.nixlore.dev> <226157.patch.bae70c172d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226157#discussion_r1182468893
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "QOwnNotes command-line snippet manager";
> +    homepage = "https://github.com/qownnotes/qc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbek totoroot ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
