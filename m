From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rome: init at 12.1.0
Date: Tue, 18 Apr 2023 19:55:09 +0000
Message-ID: <205414.rc1170506398@nixpkgs.nixlore.dev>
In-Reply-To: <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
References: <205414@nixpkgs.nixlore.dev> <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205414#discussion_r1170506398
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rome/default.nix b/pkgs/development/tools/rome/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # takes long time on x86_64-darwin
> +  requiredSystemFeatures = [ "big-parallel" ];
> +
> +  meta = with lib; {
> +    description = "A formatter, linter, bundler, and more for JavaScript, TypeScript, JSON, HTML, Markdown, and CSS";
> +    homepage = "https://rome.tools";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dit7ya ];

Feel free to add me as a maintainer. I'd love to make sure `rome` is up-to-date in nixpkgs.
