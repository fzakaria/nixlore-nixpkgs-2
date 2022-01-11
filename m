From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-applet-commandoutput: init at 2022-01-11
Date: Tue, 11 Jan 2022 09:17:24 +0000
Message-ID: <154485.rc781935278@nixpkgs.nixlore.dev>
In-Reply-To: <154485.patch.ebd6544b3eab@nixpkgs.nixlore.dev>
References: <154485@nixpkgs.nixlore.dev> <154485.patch.ebd6544b3eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154485#discussion_r781935278
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-applet-commandoutput/default.nix b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  patches = [ ./cmake.patch ];
> +  postPatch = "rm build";
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  buildInputs = [ plasma-framework kwindowsystem plasma-pa ];
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {

You're missing the license field.
