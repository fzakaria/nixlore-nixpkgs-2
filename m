From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Tue, 11 Jan 2022 16:03:20 +0000
Message-ID: <154261.rc782295494@nixpkgs.nixlore.dev>
In-Reply-To: <154261.rc782153501@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.rc782153501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r782295494
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  passthru.tests = {
> +    simple = runCommand "${pname}-tests" { } ''
> +      ${maubot}/bin/mbc --help > /dev/null
> +    '';
> +  };
> +
> +  pythonImportsCheck = [

yeah, sorry, i can't test it just yet, will fix it tomorrow
