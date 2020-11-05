From: "felix-andreas" <felix-andreas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Thu, 05 Nov 2020 15:49:57 +0000
Message-ID: <102664.rc518156611@nixpkgs.nixlore.dev>
In-Reply-To: <102664.rc517026921@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev> <102664.rc517026921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#discussion_r518156611
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-language-server/default.nix b/pkgs/development/tools/vala-language-server/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    jsonrpc-glib
> +    vala
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Code Intelligence for Vala & Genie";
> +    homepage = "https://github.com/benwaffle/vala-language-server";
> +    license = licenses.lgpl21;

thanks! fixed it
