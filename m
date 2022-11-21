From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Mon, 21 Nov 2022 03:22:53 +0000
Message-ID: <199802.rc1027510696@nixpkgs.nixlore.dev>
In-Reply-To: <199802.patch.e7cfa26a8684@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.patch.e7cfa26a8684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1027510696
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
> @@ -0,0 +1,123 @@
> [...]
> +  '';
> +
> +  disallowedReferences = [ openjdk17_headless openjdk19_headless ];
> +
> +  passthru.deps = deps;
> +
> +  meta = with lib; {
> +    homepage = "http://openjdk.java.net/projects/openjfx/";

```suggestion
    homepage = "https://openjdk.org/projects/openjfx/";
```
