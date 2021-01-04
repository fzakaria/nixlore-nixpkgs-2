From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: init at 0.0.2
Date: Mon, 04 Jan 2021 11:41:15 +0000
Message-ID: <107618.rc551267577@nixpkgs.nixlore.dev>
In-Reply-To: <107618.rc548972915@nixpkgs.nixlore.dev>
References: <107618@nixpkgs.nixlore.dev> <107618.rc548972915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107618#discussion_r551267577
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    longDecsription = ''
> +      Gitjacker downloads git repositories and extracts their contents
> +      from sites where the .git directory has been mistakenly uploaded.
> +      It will still manage to recover a significant portion of a repository
> +      even where directory listings are disabled.
> +    '';
> +    homepage = "https://github.com/liamg/gitjacker";
> +    license = licenses.unlicensed;

Updated
