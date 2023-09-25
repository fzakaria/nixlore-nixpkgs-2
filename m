From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] httpx: init at 0.43.3
Date: Mon, 25 Sep 2023 21:25:14 +0000
Message-ID: <257088.rc1336403677@nixpkgs.nixlore.dev>
In-Reply-To: <257088@nixpkgs.nixlore.dev>
References: <257088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257088#discussion_r1336403677
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "httpx is a CLI to execute requests from JetBrains Http File";
> +    homepage = "https://github.com/servicex-sh/httpx";
> +    license = licenses.apsl20;
> +    mainProgram = "httpx";
> +    maintainers = with maintainers; [ ghostbuster91 ];
> +    inherit (graalvm17-ce.meta) platforms;

tbh I am not sure about this one. After all this is a native application.
