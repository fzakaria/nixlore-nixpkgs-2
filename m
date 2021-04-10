From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.systembridge: init at 1.1.1
Date: Sat, 10 Apr 2021 22:44:43 +0000
Message-ID: <118937.rc611101943@nixpkgs.nixlore.dev>
In-Reply-To: <118937.rc611056628@nixpkgs.nixlore.dev>
References: <118937@nixpkgs.nixlore.dev> <118937.rc611056628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118937#discussion_r611101943
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systembridge/default.nix b/pkgs/development/python-modules/systembridge/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "timmo001";
> +    repo = "system-bridge-connector-py";
> +    rev = "v${version}";
> +    sha256 = "0ikdwn3a3w91ijmwgm4yjj1cz0bpnpkg2bf125x847sjh0hwc593";
> +  };
> +
> +  buildInputs = [

Thanks, should be `propagatedBuildInputs`.
