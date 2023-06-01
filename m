From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 05:46:13 +0000
Message-ID: <234428.rc1212606235@nixpkgs.nixlore.dev>
In-Reply-To: <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1212606235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/TNG/please-cli";
> +    description = "An AI helper script to create CLI commands based on GPT prompts";
> +    platforms = platforms.all;
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [

While there is no fixed consensus on the coding standard, I would use a single line for `maintainers` attribute, like it is done mostly everywhere else.
