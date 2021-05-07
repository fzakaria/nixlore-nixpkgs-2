From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avian: remove
Date: Fri, 07 May 2021 21:10:30 +0000
Message-ID: <122081.rc628528892@nixpkgs.nixlore.dev>
In-Reply-To: <122081.patch.ead35ad40e15@nixpkgs.nixlore.dev>
References: <122081@nixpkgs.nixlore.dev> <122081.patch.ead35ad40e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122081#discussion_r628528892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -971,6 +971,12 @@ mapAliases ({
>  
>    posix_man_pages = man-pages-posix; # Added 2021-04-15
>  
> +  /* Cleanup before 21.11 */
> +  avian = throw ''
> +    The package doesn't compile anymore on NixOS and both development
> +    & maintenance is abandoned by upstream.
> +  '';

do you mind adding the `# Added 2021-05-07`.

May help in the future to garbage-collect entries no one cares about in the future
