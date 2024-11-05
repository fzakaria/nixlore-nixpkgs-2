From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Tue, 05 Nov 2024 20:37:36 +0000
Message-ID: <237540.rc1829971275@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2416641702@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2416641702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1829971275
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Probabalistic Symbolic Model Checker";
> +
> +    homepage = "https://www.prismmodelchecker.org";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.astrobeastie ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "A Probabalistic Symbolic Model Checker";

    homepage = "https://www.prismmodelchecker.org";
    license = lib.licenses.gpl2;
    maintainers = [ lib.maintainers.astrobeastie ];
    platforms = lib.platforms.unix;
```
