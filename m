From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pySmartDL: init at 1.3.4
Date: Mon, 06 Jun 2022 15:46:51 +0000
Message-ID: <176421.rc890287834@nixpkgs.nixlore.dev>
In-Reply-To: <176421.rc889984539@nixpkgs.nixlore.dev>
References: <176421@nixpkgs.nixlore.dev> <176421.rc889984539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176421#discussion_r890287834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pySmartDL/default.nix b/pkgs/development/python-modules/pySmartDL/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/iTaybb/pySmartDL";
> +    description = "A Smart Download Manager for Python";
> +    license = licenses.unlicense;
> +    platforms = [ "x86_64-linux" ];

Yeah, looking at the documentation I guess it could be `platforms.linux`. Thanks for the feedback.
