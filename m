From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Tue, 10 Jan 2023 22:00:30 +0000
Message-ID: <209769.rc1066388511@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1065624246@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1065624246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1066388511
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    gnused
> +    socat
> +  ];
> +  binPaths = builtins.map (x: "${x}/bin") buildInputs;
> +  paths = builtins.concatStringsSep ":" binPaths;
> +in
> +pkgs.stdenv.mkDerivation {
> +  name = "simple-dlna-browser";

There is no version. Should I take the commit ID as the version?
