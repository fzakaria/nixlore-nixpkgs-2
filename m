From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rucredstash: init at 0.9.0
Date: Mon, 17 Jan 2022 23:56:00 +0000
Message-ID: <155135.rc786336898@nixpkgs.nixlore.dev>
In-Reply-To: <155135.patch.424e937b7bd8@nixpkgs.nixlore.dev>
References: <155135@nixpkgs.nixlore.dev> <155135.patch.424e937b7bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155135#discussion_r786336898
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rucredstash/default.nix b/pkgs/tools/security/rucredstash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # presence of certain AWS infrastructure
> +  doCheck = false;
> +
> +  cargoSha256 = "0qnfrwpdvjksc97iiwn1r6fyqaqn0q3ckbdzswf9flvwshqzb6ih";
> +
> +  meta = with lib; {
> +    description =
> +      "Rust port for credstash. Manages credentials securely in AWS cloud.";

There shouldn't be a dot at the end of `meta.description`
```suggestion
    description = "Rust port for credstash. Manages credentials securely in AWS cloud";
```
