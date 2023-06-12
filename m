From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 13:50:32 +0000
Message-ID: <236839.rc1226702459@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226547074@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226547074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226702459
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "deck";
> +  version = "1.22.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kong";
> +    repo = "deck";
> +    rev = "v${version}";
> +    sha256 = "sha256-BCx4bw+FrnH291sp52Dz+dc6cYtoLAt8fmdF6YbmgOE=";

I fully agree. Let's say that Rome wasn't built in one day and things are being improved step by step.

I personally welcome this change and try to ask contributor to change their code when I see these lying around :)
