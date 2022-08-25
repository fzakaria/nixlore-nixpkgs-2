From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m: 0.5.3+git20190105 -> 0.5.3+git20220429
Date: Thu, 25 Aug 2022 20:29:50 +0000
Message-ID: <188227.rc955391266@nixpkgs.nixlore.dev>
In-Reply-To: <188227.rc955383928@nixpkgs.nixlore.dev>
References: <188227@nixpkgs.nixlore.dev> <188227.rc955383928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188227#discussion_r955391266
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
> @@ -12,8 +12,6 @@ assert graphicsSupport -> imlib2 != null;
>  assert x11Support -> graphicsSupport && libX11 != null;
>  assert mouseSupport -> gpm-ncurses != null;

Removed!
