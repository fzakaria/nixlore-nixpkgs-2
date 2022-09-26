From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add readstat and pyreadstat
Date: Mon, 26 Sep 2022 21:05:24 +0000
Message-ID: <192277.rc980503164@nixpkgs.nixlore.dev>
In-Reply-To: <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
References: <192277@nixpkgs.nixlore.dev> <192277.patch.35d5dd798958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192277#discussion_r980503164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/readstat/default.nix b/pkgs/applications/science/math/readstat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/WizardMac/ReadStat";
> +    description = "Command-line tool (+ C library) for converting SAS, Stata, and SPSS files";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ swflint ];
> +
> +    mainProgram = "readstat";
> +

```suggestion
```
That is the default
