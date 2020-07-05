From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 17:18:09 +0000
Message-ID: <92339.rc449899423@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449887699@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449887699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449899423
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    };
> +
> +    propagatedBuildInputs = with python3.pkgs; [
> +      requests
> +      six
> +    ];
> +
> +    doCheck = false;

NVM, I was looking at the development branch of the package instead of the tagged release, test should now run and pass with the commit I just pushed.
