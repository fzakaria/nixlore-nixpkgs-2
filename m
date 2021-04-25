From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 19:26:29 +0000
Message-ID: <120619.rc619863828@nixpkgs.nixlore.dev>
In-Reply-To: <120619.r644173355@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.r644173355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r619863828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semiphemeral/default.nix b/pkgs/development/python-modules/semiphemeral/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Automatically delete your old tweets, except for the ones you want to keep";
> +    homepage = "https://github.com/micahflee/semiphemeral";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ amanjeev ];
> +  };
> +}

add a final `\n`
