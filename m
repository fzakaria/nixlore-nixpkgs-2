From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.faraday-agent-parameters-types: add mising dependency
Date: Thu, 28 Apr 2022 06:39:33 +0000
Message-ID: <170723.rc860535159@nixpkgs.nixlore.dev>
In-Reply-To: <170723.rc860445400@nixpkgs.nixlore.dev>
References: <170723@nixpkgs.nixlore.dev> <170723.rc860445400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170723#discussion_r860535159
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix b/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
> @@ -28,7 +30,10 @@ buildPythonPackage rec {
>        --replace '"pytest-runner",' ""
>    '';
>  
> -  pythonImportsCheck = [ "faraday_agent_parameters_types" ];

Because the binary and the module are a bit different in regard of their runtime requirement. `import xyz` usually works without `packaging`.
