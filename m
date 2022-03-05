From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goflow: init at 3.4.3
Date: Sat, 05 Mar 2022 21:06:26 +0000
Message-ID: <162746.rc820148035@nixpkgs.nixlore.dev>
In-Reply-To: <162746.rc820142872@nixpkgs.nixlore.dev>
References: <162746@nixpkgs.nixlore.dev> <162746.rc820142872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162746#discussion_r820148035
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow/default.nix b/pkgs/tools/networking/goflow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorSha256 = "sha256-fOlfVI8v7KqNSRhAPlZBSHKfZRlCbCgjnMV/6bsqDhg=";
> +
> +  meta = with lib; {
> +    description = "This application is a NetFlow/IPFIX/sFlow collector in Go.";
> +    homepage = "https://github.com/cloudflare/goflow";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ heph2 ];
> +    platforms = platforms.linux;

https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms says that there won't be prebuilt binaries then though.
