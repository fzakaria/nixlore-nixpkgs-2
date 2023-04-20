From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] typst-fmt: init at unstable-2023-04-16
Date: Thu, 20 Apr 2023 01:13:31 +0000
Message-ID: <226469.rc1171984645@nixpkgs.nixlore.dev>
In-Reply-To: <226469@nixpkgs.nixlore.dev>
References: <226469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226469#discussion_r1171984645
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst-fmt/default.nix b/pkgs/tools/typesetting/typst-fmt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  outputs = [ "out" ];
> +
> +  meta = with lib; {
> +    description = "A formatter for the Typst language";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ geri1701 ];
> +  };

Please add the homepage.
