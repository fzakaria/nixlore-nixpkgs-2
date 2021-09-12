From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mizani: init at 0.7.3
Date: Sun, 12 Sep 2021 07:54:04 +0000
Message-ID: <137458.rc706784685@nixpkgs.nixlore.dev>
In-Reply-To: <137458.patch.0bf323812d46@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev> <137458.patch.0bf323812d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458#discussion_r706784685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  checkInputs = [ pytest-cov pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Scales for Python";
> +    homepage    = "https://github.com/has2k1/mizani";
> +    license     = licenses.bsd3;
> +    maintainers = with maintainers; [ samuela ];

I suggest to follow the settings of `nixpkgs-fmt` for the formatting. The chance is high that with the first update/change by an other contributor this layout will be updated.
