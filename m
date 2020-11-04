From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: init at 1.1.0
Date: Wed, 04 Nov 2020 20:35:36 +0000
Message-ID: <102822.rc517616053@nixpkgs.nixlore.dev>
In-Reply-To: <102822.patch.d5edfc50ef44@nixpkgs.nixlore.dev>
References: <102822@nixpkgs.nixlore.dev> <102822.patch.d5edfc50ef44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102822#discussion_r517616053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:11xm47p7n79mq2zkv9q9m5v4a1gga01pkzi2j42gq1ma9hwz4idz";
> +  };
> +
> +  vendorSha256 = "sha256:1552k85z4s6gv7sss7dccv3h8x22j2sr12icp6s7s0a3i4iwyksw";
> +
> +  meta = with stdenv.lib; {
> +    description = "Query and update data structures from the command line. Comparable to jq/yq but supports JSON, TOML, YAML and XML with zero runtime dependencies.";

Can you convert this into longDescription and add a short one for description ?
