From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 19:53:01 +0000
Message-ID: <147408.rc759611610@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759611610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +       }
> +      diff --git a/src/lms/main.cpp b/src/lms/main.cpp
> +      index 98c0cec..b60e26a 100644
> +      --- a/src/lms/main.cpp
> +      +++ b/src/lms/main.cpp
> +      @@ -53,7 +53,7 @@ generateWtConfig(std::string execPath)
> +       	const std::filesystem::path wtConfigPath {Service<IConfig>::get()->getPath("working-dir") / "wt_config.xml"};
> +       	const std::filesystem::path wtLogFilePath {Service<IConfig>::get()->getPath("log-file", "/var/log/lms.log")};

Please write that into a file.
