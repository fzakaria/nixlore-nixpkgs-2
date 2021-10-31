From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:03:49 +0000
Message-ID: <144037.rc739889124@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887293@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739889124
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      # - Vertex and fragment shaders under GNU/GPLv2 and later
> +      # - Images (png, ico) with not clear license
> +      # - Audio files (wav, ogg) with not clear license
> +      license = licenses.unfree;
> +    };
> +  };
> +
> +  unwrappedName = "${pname}-unwrapped";

I’ve tried it first but it failed with a weird error. Let me see if I can get that error message.
