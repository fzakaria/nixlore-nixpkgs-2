From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kleopatra: fix broken build
Date: Tue, 30 Aug 2022 14:29:34 +0000
Message-ID: <188974.rc958559151@nixpkgs.nixlore.dev>
In-Reply-To: <188974.rc958554184@nixpkgs.nixlore.dev>
References: <188974@nixpkgs.nixlore.dev> <188974.rc958554184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188974#discussion_r958559151
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kleopatra.nix b/pkgs/applications/kde/kleopatra.nix
> @@ -18,4 +18,11 @@ mkDerivation {
>      boost gpgme kcmutils kdbusaddons kiconthemes kitemmodels kmime
>      knotifications kwindowsystem kxmlgui libkleo kcrash
>    ];
> +
> +  patches = [

Fixed
