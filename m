From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: init at 0.14.0
Date: Wed, 08 Sep 2021 18:18:14 +0000
Message-ID: <136806.rc704664921@nixpkgs.nixlore.dev>
In-Reply-To: <136806.rc704654590@nixpkgs.nixlore.dev>
References: <136806@nixpkgs.nixlore.dev> <136806.rc704654590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136806#discussion_r704664921
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    description = "Efficient Duplicate File Finder and Remover";
> +    homepage = "https://github.com/pkolaczk/fclones";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cyounkins ];
> +  };
> +}
> +

Is there a style guide I'm missing? If there is I'll adhere to it.

I thought it was good practice to have a newline at the end of a file due to POSIX standards - https://stackoverflow.com/questions/729692/why-should-text-files-end-with-a-newline
