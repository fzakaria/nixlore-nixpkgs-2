From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior-tui: init at 0.9.5
Date: Wed, 06 Jan 2021 19:03:15 +0000
Message-ID: <108592.rc552906613@nixpkgs.nixlore.dev>
In-Reply-To: <108592.patch.bfb239d3b3bf@nixpkgs.nixlore.dev>
References: <108592@nixpkgs.nixlore.dev> <108592.patch.bfb239d3b3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108592#discussion_r552906613
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior-tui/default.nix b/pkgs/applications/misc/taskwarrior-tui/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoSha256 = "11zpy3whzir9mlbvf0jyscqwj9z44a6s5i1bc2cnxyciqy9b57md";
> +
> +  meta = with stdenv.lib; {
> +    description = "A terminal user interface for taskwarrior ";
> +    homepage = "https://github.com/kdheepak/taskwarrior-tui";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ matthiasbeyer ];

platforms is missing
