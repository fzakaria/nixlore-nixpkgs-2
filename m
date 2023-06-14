From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downonspot: unstable-2021-10-13 -> unstable-2023-11-26
Date: Wed, 14 Jun 2023 12:06:07 +0000
Message-ID: <237725.rc1229497776@nixpkgs.nixlore.dev>
In-Reply-To: <237725.patch.4c883d3fcbbe@nixpkgs.nixlore.dev>
References: <237725@nixpkgs.nixlore.dev> <237725.patch.4c883d3fcbbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237725#discussion_r1229497776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/downonspot/Cargo.lock.patch b/pkgs/applications/misc/downonspot/Cargo.lock.patch
> @@ -0,0 +1,96 @@
> [...]
> + dependencies = [
> +  "byteorder",
> +  "cpal",
> +@@ -1556,7 +1556,7 @@ dependencies = [
> + [[package]]
> + name = "librespot-protocol"
> + version = "0.4.2"
> +-source = "git+ssh://git@github.com/oSumAtrIX/free-librespot.git#e28eed5d389803d2d64a57ad022e0c3a6c080864"

Please try to upstream this patch
