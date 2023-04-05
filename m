From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Wed, 05 Apr 2023 20:43:05 +0000
Message-ID: <224854.rc1159004842@nixpkgs.nixlore.dev>
In-Reply-To: <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev> <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#discussion_r1159004842
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/promexplorer/default.nix b/pkgs/tools/misc/promexplorer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  buildInputs = with nimPackages; [ illwill illwillwidgets ];
> +
> +  meta = with lib; {
> +    description = "A simple tool to explore prometheus exporter metrics";
> +    homepage = "https://github.com/marcusramberg/promexplorer";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
