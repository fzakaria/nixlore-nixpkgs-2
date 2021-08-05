From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 05 Aug 2021 07:28:11 +0000
Message-ID: <126990.rc683198936@nixpkgs.nixlore.dev>
In-Reply-To: <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r683198936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32428,4 +32428,14 @@ in
> [...]
> +  ippcrypto-with-load-mitigation = ippcrypto.override {
> +    mitigation = "LOAD";
> +  };
> +  ippcrypto-with-branch-mitigation = ippcrypto.override {
> +    mitigation = "CF";
> +  };
> +
> +  sgxsdk = callPackage ../os-specific/linux/sgxsdk {};

Please sort those entries and don't append them to the end of the file.
