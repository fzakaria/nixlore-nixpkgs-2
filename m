From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didu: init at 2.5.1
Date: Sun, 26 Jun 2022 20:36:48 +0000
Message-ID: <168553.rc906868055@nixpkgs.nixlore.dev>
In-Reply-To: <168553.patch.714182c27ef9@nixpkgs.nixlore.dev>
References: <168553@nixpkgs.nixlore.dev> <168553.patch.714182c27ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168553#discussion_r906868055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/didu/default.nix b/pkgs/tools/misc/didu/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with lib; {
> +    description = "Duration conversion between units";
> +    homepage = "https://codeberg.org/papojari/didu";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [ papojari ];
> +  };
> +}
> +

one final new line to much
