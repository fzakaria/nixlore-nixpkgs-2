From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.117.6 -> 0.118.0
Date: Thu, 19 Nov 2020 23:41:05 +0000
Message-ID: <104202.rc527276843@nixpkgs.nixlore.dev>
In-Reply-To: <104202.rc526921999@nixpkgs.nixlore.dev>
References: <104202@nixpkgs.nixlore.dev> <104202.rc526921999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104202#discussion_r527276843
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-zigate/default.nix b/pkgs/development/python-modules/zigpy-zigate/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "zigpy";
>      repo = "zigpy-zigate";
> -    rev = version;
> +    rev = "v${version}";
>      sha256 = "EV6DV+BytUcPMtzYVKDnq/Uv2efg3stjL5uVlL62II4=";

that's my bad, must have been looking at an old "files changed"
