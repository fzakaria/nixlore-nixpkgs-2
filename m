From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] license-generator: init at 0.8.1
Date: Tue, 15 Mar 2022 17:23:19 +0000
Message-ID: <164265.rc827234880@nixpkgs.nixlore.dev>
In-Reply-To: <164265.patch.3f17d46820e7@nixpkgs.nixlore.dev>
References: <164265@nixpkgs.nixlore.dev> <164265.patch.3f17d46820e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164265#discussion_r827234880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/license-generator/default.nix b/pkgs/tools/misc/license-generator/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +      inherit pname version;
> +      sha256 = "sha256-ZVhsbaJJ9WBcQPx2yikIAQJeBXwC6ZAJkfCRmokNV3I=";
> +    };
> +
> +    cargoSha256 = "sha256-Yh9q/aYHXUF2eIFpJ7ccgeyIO5mQMgRDCNr+ZyS166Y=";
> +
> +    meta = with lib; {
> +      description = "A command-line tool for generating license files.";

```suggestion
      description = "Command-line tool for generating license files";
```

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
