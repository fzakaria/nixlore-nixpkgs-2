From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 12:41:10 +0000
Message-ID: <146458.rc752202738@nixpkgs.nixlore.dev>
In-Reply-To: <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev> <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#discussion_r752202738
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Trinsic CLI";
> +    longDescription = ''
> +      Command line interface for Trinsic Ecosystems
> +    '';
> +    homepage = "https://trinsic.id/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Maintainers needs to be set
