From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 21 Mar 2023 10:56:30 +0000
Message-ID: <221318.rc1143201380@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1143183204@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1143183204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1143201380
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -158,6 +170,59 @@ in {
> [...]
> +            "systemd"
> +
> +            # Support for oEmbed URL previews
> +            "url-preview"
> +
> +            # Support internationalized domain names in user-search
> +            "user-search"
> +          ]

I'm not sure how either solution is going to look on s.n.o.. Do you have other examples in mind, which we can use to get an idea?
