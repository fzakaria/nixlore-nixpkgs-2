From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Mon, 11 Oct 2021 13:05:03 +0000
Message-ID: <138849.rc726099652@nixpkgs.nixlore.dev>
In-Reply-To: <138849.patch.d593b41c55f4@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.patch.d593b41c55f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r726099652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "Radically simple IT automation";
> +    homepage = "https://www.ansible.com";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ilpianista ];
> +  };
> +}
> +

One final new line to much.
