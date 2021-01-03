From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sun, 03 Jan 2021 09:17:33 +0000
Message-ID: <104054.rc550979313@nixpkgs.nixlore.dev>
In-Reply-To: <104054.rc549152748@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.rc549152748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r550979313
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "09ii5z6nah21y6d49jfqrbqg6y6rvk764jg27yxlq4wlklhb4lmq";
> +  };
> +
> +  doCheck = false;

Sorry, that was an oversight on my part. I've removed it, and re-pushed. Thanks for noticing it.
