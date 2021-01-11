From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Mon, 11 Jan 2021 00:46:47 +0000
Message-ID: <108946.rc554649227@nixpkgs.nixlore.dev>
In-Reply-To: <108946.rc554594366@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.rc554594366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r554649227
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/babelfish.nix b/pkgs/shells/fish/plugins/babelfish.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorSha256 = "0xjy50wciw329kq1nkd7hhaipcp4fy28hhk6cdq21qwid6g21gag";
> +
> +  meta = with lib; {
> +    description = "Translate bash scripts to fish";
> +    homepage = "https://github.com/bouk/babelfish";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.kevingriffin ];

Will do. Thank you!
