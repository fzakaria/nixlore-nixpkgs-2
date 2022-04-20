From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 00:48:17 +0000
Message-ID: <169296.rc853637917@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc853429869@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc853429869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853637917
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
> @@ -0,0 +1,107 @@
> +if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then

They ought to be the same, but it would be strange to reference files from qt-5 when packaging qt-6, isn't it?
