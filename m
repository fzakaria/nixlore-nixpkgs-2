From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dark-mode-notify: init at 2022-07-18
Date: Mon, 07 Aug 2023 17:41:26 +0000
Message-ID: <243280.rc1286203140@nixpkgs.nixlore.dev>
In-Reply-To: <243280.patch.b632adedecec@nixpkgs.nixlore.dev>
References: <243280@nixpkgs.nixlore.dev> <243280.patch.b632adedecec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243280#discussion_r1286203140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,61 +1,61 @@
> [...]
> -      name = "Your name";
> +  ```nix
> +  handle = {
> +  # Required
> +  name = "Your name";
>  
> -      # Optional, but at least one of email, matrix or githubId must be given
> -      email = "address@example.org";

Please revert all the formatting changes done in this file
