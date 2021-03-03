From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Wed, 03 Mar 2021 18:55:32 +0000
Message-ID: <113994.rc586695700@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc586684032@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc586684032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r586695700
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    Wand
> +  ];
> +
> +  meta = with lib; {
> +    description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
> +    maintainers = with maintainers; [ pborzenkov ];
> +    homepage = "https://github.com/janeczku/calibre-web";
> +    license = licenses.gpl3;

The README doesn't have any info, but some of the files in the repo has the following phrase in the header comment:

> either version 3 of the License, or (at your option) any later version.

So I'll update the PR with `gpl3Plus`.
