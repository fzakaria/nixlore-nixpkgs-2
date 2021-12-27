From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: init 0.5.0
Date: Mon, 27 Dec 2021 08:53:23 +0000
Message-ID: <151216.rc775400334@nixpkgs.nixlore.dev>
In-Reply-To: <151216.rc775281493@nixpkgs.nixlore.dev>
References: <151216@nixpkgs.nixlore.dev> <151216.rc775281493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151216#discussion_r775400334
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [
> +    poetry
> +  ];
> +
> +  meta = with lib;

Sure. This wouldn't have happened if github would be able to provide a proper editor for these suggestions. Maybe resort to send me patches the next time (via email or just tell me to pull from a publicly reachable remote)! :+1:
