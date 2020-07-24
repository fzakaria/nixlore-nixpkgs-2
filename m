From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnix-hashes: init at 0.1.0
Date: Fri, 24 Jul 2020 17:51:44 +0000
Message-ID: <93778.rc460202302@nixpkgs.nixlore.dev>
In-Reply-To: <93778@nixpkgs.nixlore.dev>
References: <93778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93778#discussion_r460202302
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rnix-hashes/default.nix b/pkgs/tools/package-management/rnix-hashes/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  cargoSha256 = "Z4ejlg9+q6OzvzIkfstmRpI5mAj8MZzm/op2FQdkl3E=";
> +
> +  meta = with lib; {
> +    description = "Nix Hash Converter";
> +    homepage = "https://github.com/numtide/rnix-hashes";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ rizary ];

You can't add yourself as maintainer here if you're not listed in `maintainers/maintainer-list.nix`.
