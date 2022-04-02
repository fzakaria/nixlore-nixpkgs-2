From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sat, 02 Apr 2022 23:33:16 +0000
Message-ID: <162835.rc841131016@nixpkgs.nixlore.dev>
In-Reply-To: <162835.rc841121942@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.rc841121942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r841131016
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorSha256 = "sha256-lNpWXKtnzwySzinNPxAKuaLqweWuS6zz8s2W4xXWlqM=";
> +
> +  # Some tests violates sandbox constraints.
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s" "-w" "-X github.com/neilotoole/sq/cli/buildinfo.Version=${version}"

To be fair, @0x4A6F seems to be more knowledgeable about Go than me. :)
