From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] home-assistant 2021.5 dependency bumps
Date: Mon, 03 May 2021 14:10:36 +0000
Message-ID: <121457.rc625113014@nixpkgs.nixlore.dev>
In-Reply-To: <121457.rc625108651@nixpkgs.nixlore.dev>
References: <121457@nixpkgs.nixlore.dev> <121457.rc625108651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121457#discussion_r625113014
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  checkInputs = [
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python project to create a proxy to capture authentication information from a webpage";

Applied, thanks!
