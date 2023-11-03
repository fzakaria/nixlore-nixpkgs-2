From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certinfo: init at 1.0.21
Date: Fri, 03 Nov 2023 13:11:01 +0000
Message-ID: <250188.rc1381660502@nixpkgs.nixlore.dev>
In-Reply-To: <250188.patch.ff6109bdadfc@nixpkgs.nixlore.dev>
References: <250188@nixpkgs.nixlore.dev> <250188.patch.ff6109bdadfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250188#discussion_r1381660502
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/certinfo/default.nix b/pkgs/tools/security/certinfo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "Print x509 certificate info";
> +    homepage = "https://github.com/pete911/certinfo";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Please add yourself as a maintainer.
