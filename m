From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: init at 0.0.4
Date: Thu, 04 May 2023 12:40:20 +0000
Message-ID: <229827.rc1184958367@nixpkgs.nixlore.dev>
In-Reply-To: <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
References: <229827@nixpkgs.nixlore.dev> <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229827#discussion_r1184958367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "QOwnNotes command-line snippet manager";
> +    homepage = "https://github.com/qownnotes/qc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbek totoroot ];
> +    platforms = platforms.unix;

Adding platforms here is redundant
