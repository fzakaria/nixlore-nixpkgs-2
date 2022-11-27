From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sun, 27 Nov 2022 21:18:31 +0000
Message-ID: <201671.rc1033011054@nixpkgs.nixlore.dev>
In-Reply-To: <201671.rc1027022870@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.rc1027022870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1033011054
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  # There are no checks for steamos-devkit
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "SteamOS Devkit Client";
> +    homepage = "https://gitlab.steamos.cloud/devkit/steamos-devkit";
> +    license = licenses.mit;
> +    # Untested on darwin

I'll just enable darwin and see if ofborg builds it, otherwise I will disable again and update the comment and then mark as resolved.
