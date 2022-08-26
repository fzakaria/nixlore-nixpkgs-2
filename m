From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclint: init at 0.3.4
Date: Fri, 26 Aug 2022 03:33:19 +0000
Message-ID: <188300.rc955619564@nixpkgs.nixlore.dev>
In-Reply-To: <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
References: <188300@nixpkgs.nixlore.dev> <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188300#discussion_r955619564
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eclint/default.nix b/pkgs/development/tools/eclint/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-9i2oAqFXflWGeBumE/5njaafBRhuRQSbA/ggUS72fwk=";
> +  };
> +
> +  vendorSha256 = "sha256-XAyHy7UAb2LgwhsxaJgj0Qy6ukw9szeRC9JkRb+zc0Y=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/greut/eclint";

github is a mirror

```suggestion
    homepage = "https://gitlab.com/greut/eclint";
```
