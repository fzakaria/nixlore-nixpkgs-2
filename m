From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Mon, 11 Jan 2021 22:42:16 +0000
Message-ID: <104919.rc555386850@nixpkgs.nixlore.dev>
In-Reply-To: <104919.rc554564374@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.rc554564374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r555386850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # has no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A git-annex special remote for Google Drive";
> +    homepage = "https://pypi.org/project/git-annex-remote-googledrive/";
> +    license = licenses.gpl3;

gpl3 is ambiguous and in the way of being deprecated. Please help with that goal by not adding new occurrencs of deprecated licenses.
