From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Sat, 08 Jan 2022 01:20:08 +0000
Message-ID: <153803.rc780607778@nixpkgs.nixlore.dev>
In-Reply-To: <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.patch.8cb070da131c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780607778
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "You shouldn't ever lose your work if you're using Git.";
> +    longDescription = ''
> +    Dura is a background process that watches your Git repositories and commits

Indent this, two spaces, 80-column limit.
