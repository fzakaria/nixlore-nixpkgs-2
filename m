From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: init at 0.8.0
Date: Wed, 09 Jun 2021 10:53:15 +0000
Message-ID: <125884.rc648189601@nixpkgs.nixlore.dev>
In-Reply-To: <125884.rc646058092@nixpkgs.nixlore.dev>
References: <125884@nixpkgs.nixlore.dev> <125884.rc646058092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125884#discussion_r648189601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    gst-plugins-good
> +  ]);
> +  cmakeFlags = [ "-DWITH_GSTREAMER=ON" ];
> +
> +  meta = with lib; {
> +    description = "Cross-platform C++ XMPP client and server library";
> +    homepage = "https://github.com/qxmpp-project/qxmpp";
> +    license = licenses.lgpl21;

Actually it is lgpl21Plus https://github.com/qxmpp-project/qxmpp/blob/master/src/client/QXmppArchiveManager.cpp#L15. The license texts for both are the same.
