From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod-arpeggiator-lv2: init at unstable-2021-11-09
Date: Sun, 12 Dec 2021 07:44:17 +0000
Message-ID: <149484.rc767236195@nixpkgs.nixlore.dev>
In-Reply-To: <149484.rc767219321@nixpkgs.nixlore.dev>
References: <149484@nixpkgs.nixlore.dev> <149484.rc767219321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149484#discussion_r767236195
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mod-arpeggiator-lv2/default.nix b/pkgs/applications/audio/mod-arpeggiator-lv2/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "moddevices";
> +    repo = pname;
> +    rev = "82f3d9f159ce216454656a8782362c3d5ed48bed";
> +    sha256 = "sha256-1KiWMTVTTf1/iR4AzJ1Oe0mOrWN5edsZN0tQMidgnRA=";
> +  };
> +
> +  buildInputs = [ lv2 pkg-config vim];

Oh, no, my mistake.
