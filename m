From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Mon, 12 Apr 2021 02:07:10 +0000
Message-ID: <118348.rc611287534@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r611287534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +let
> +  deps = stdenv.mkDerivation {
> +    name = "kotlin-language-server-deps";
> +    src = fetchFromGitHub {
> +      owner = "fwcd";
> +      repo = "kotlin-language-server";
> +      rev = "1.1.1";

```suggestion
      rev = version;
```
