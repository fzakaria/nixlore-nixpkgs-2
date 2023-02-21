From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 21 Feb 2023 19:58:50 +0000
Message-ID: <217229.rc1113511827@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112308890@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112308890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1113511827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    }
> +    {
> +      url = "https://github.com/MasterQ32/zig-uri";
> +      rev = "e879df3a236869f92298fbe2db3c25e6e84cfd4c";
> +      sha256 = "sha256-OUS/5wIg3Le0qjpO1WlvQcI05jhR1k49ABQY+aZSn5E=";
> +    }
> +    {
> +      url = "https://github.com/marlersoft/zigwin32";

and the best part: we don't need windows
