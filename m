From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 29 May 2023 04:07:22 +0000
Message-ID: <223575.rc1208852336@nixpkgs.nixlore.dev>
In-Reply-To: <223575.rc1208492704@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.rc1208492704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1208852336
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,23 +1,42 @@
> [...]
> +    libuuid
> +    pkg-config
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    qtbase
> +    qttools

I'm not sure.
Should I include the optional `qtwebengine` in the `nativeBuildInputs` as well?
