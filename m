From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Thu, 23 Mar 2023 14:34:40 +0000
Message-ID: <217930.rc1146295927@nixpkgs.nixlore.dev>
In-Reply-To: <217930.patch.6b6f3f188c1e@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev> <217930.patch.6b6f3f188c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#discussion_r1146295927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -2,7 +2,7 @@
>  , version
>  , meta
>  , updateScript ? null
> -, binaryName ? "firefox"
> +, binaryName ? pname

Does not this break `firefox-esr-102`?
