From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Tue, 12 Jan 2021 20:39:30 +0000
Message-ID: <108946.rc556075226@nixpkgs.nixlore.dev>
In-Reply-To: <108946.patch.8d0ddfc1b64b@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.patch.8d0ddfc1b64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r556075226
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  vendorSha256 = "0xjy50wciw329kq1nkd7hhaipcp4fy28hhk6cdq21qwid6g21gag";
> +
> +  meta = with lib; {
> +    description = "Translate bash scripts to fish";
> +    homepage = "https://github.com/bouk/babelfish";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bouk kevingriffin ];

FYI, if `meta.platforms` is not set, the package won't be substitutable from the cache. Fixed in https://github.com/NixOS/nixpkgs/pull/109178.
