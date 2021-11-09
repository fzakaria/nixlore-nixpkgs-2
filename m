From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Tue, 09 Nov 2021 17:12:14 +0000
Message-ID: <142153.rc745835115@nixpkgs.nixlore.dev>
In-Reply-To: <142153@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r745835115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/backup-github-repo/default.nix b/pkgs/tools/backup/backup-github-repo/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  publishBinsFor = [ ];
> +
> +  meta = with lib; {
> +    description = "Computer management web app";
> +    homepage = "https://meshcentral.com/info/";
> +    maintainers = [ maintainers.lheckemann ];

cc @lheckemann do you agree?
