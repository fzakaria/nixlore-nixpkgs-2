From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarlz: init at 0.11
Date: Thu, 02 Dec 2021 12:50:01 +0000
Message-ID: <148157.rc761061619@nixpkgs.nixlore.dev>
In-Reply-To: <148157.patch.3044ba26b96c@nixpkgs.nixlore.dev>
References: <148157@nixpkgs.nixlore.dev> <148157.patch.3044ba26b96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148157#discussion_r761061619
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/tarlz/default.nix b/pkgs/tools/archivers/tarlz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.nongnu.org/lzip/${pname}.html";
> +    description =
> +      "Massively parallel combined implementation of the tar archiver and the lzip compressor";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
> +    mantainers = with maintainers; [ ehmry ];

```suggestion
    maintainers = with maintainers; [ ehmry ];
```
