From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 31 Oct 2021 22:50:05 +0000
Message-ID: <144010.rc739887545@nixpkgs.nixlore.dev>
In-Reply-To: <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev> <144010.patch.47087065bcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#discussion_r739887545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = lib.toUpper pname;
> +    rev = "${lib.toUpper pname}-${version}";
> +    sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
> +    fetchSubmodules = withWebSocket;

Please use the websocketpp from nixpkgs.
