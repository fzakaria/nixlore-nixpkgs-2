From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Sun, 10 Jan 2021 13:01:42 +0000
Message-ID: <104919.rc554564448@nixpkgs.nixlore.dev>
In-Reply-To: <104919.patch.f1e9be8dc00d@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.patch.f1e9be8dc00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r554564448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drivelib/default.nix b/pkgs/development/python-modules/drivelib/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    google-auth-oauthlib
> +    google-auth-httplib2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Easy access to the most common Google Drive API calls";
> +    homepage = "https://pypi.org/project/drivelib/";
> +    license = licenses.gpl3;

Is it gpl3Only or gpl3Plus?
