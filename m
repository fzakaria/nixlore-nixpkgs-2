From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-apps: init at 0.0.8-rc5
Date: Thu, 29 Dec 2022 16:56:11 +0000
Message-ID: <208255.rc1059058532@nixpkgs.nixlore.dev>
In-Reply-To: <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
References: <208255@nixpkgs.nixlore.dev> <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208255#discussion_r1059058532
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-apps/default.nix b/pkgs/applications/radio/ax25-apps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  configureFlags = [
> +    "--sysconfdir=/etc"
> +    "--program-transform-name=s@^call$@ax&@;s@^listen$@ax&@"
> +  ];
> +
> +  meta = with lib; {
> +    description = "AX.25 ham radio applications";

Matching spec.in in the pkg source https://linux-ax25.in-berlin.de/cgit/ax25-apps.git/tree/ax25-apps.spec.in#n4
