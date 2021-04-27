From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 27 Apr 2021 20:30:55 +0000
Message-ID: <119719.rc621578308@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r621578308
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafile-server";
> +    rev = "v${version}-server";
> +    sha256 = "1lmp3hld3sgfjbzzv0vigpfgyrx37277wwdg2bvm5ipl9as2jga8";
> +  };
> +
> +  patches = [ ./recent-libevhtp.patch ];

I'm not sure this is enough, in my most recent test http upload failed.

**edit**: confirmed, after switching back to seafile's fork http upload is functional again.
