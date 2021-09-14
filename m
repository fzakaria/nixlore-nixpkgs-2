From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 14 Sep 2021 04:23:59 +0000
Message-ID: <91380.rc707898208@nixpkgs.nixlore.dev>
In-Reply-To: <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r707898208
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsprofiler/default.nix b/pkgs/development/python-modules/tlsprofiler/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        repo = "nassl";
> +        rev = "7321a149b98175ca20af41561eb04bcb3b7cba41";
> +        sha256 = "124sx3b0a6bq1w0w5vx4prczmck8n46knxz19ma7acnw5mrdbnx4";
> +      };
> +
> +      patches = [
> +        # Apply upstream patch to update expired cert chain
> +        ./nassl-0001-Fix-test.patch

If this is an upstream patch can we use fetchpatch instead?
