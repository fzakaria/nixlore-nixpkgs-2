From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: init at 6.0.0-rc1
Date: Fri, 31 Dec 2021 12:40:25 +0000
Message-ID: <152858.rc776998048@nixpkgs.nixlore.dev>
In-Reply-To: <152858.patch.56fe75efd43c@nixpkgs.nixlore.dev>
References: <152858@nixpkgs.nixlore.dev> <152858.patch.56fe75efd43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152858#discussion_r776998048
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GUI Firewall Management Application";
> +    homepage    = "https://github.com/fwbuilder/fwbuilder";
> +    license     = licenses.gpl2;
> +    platforms   = platforms.linux;
> +    maintainers = [ maintainers.elatov ];
> +  };

This should really be at the end of the file
