From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Sun, 24 Jan 2021 11:18:45 +0000
Message-ID: <110663.rc563276703@nixpkgs.nixlore.dev>
In-Reply-To: <110663.rc563275982@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev> <110663.rc563275982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#discussion_r563276703
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-lsp.nix b/pkgs/applications/editors/kakoune/plugins/kak-lsp.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0g67s6n45rxvv1q5s7x5ajh5n16p68bhlsrsjp46qamrraz63d68";
> +
> +  meta = with lib; {
> +    description = "Kakoune Language Server Protocol Client";
> +    homepage = "https://github.com/kak-lsp/kak-lsp";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ abbe ];
> +    platform = platforms.all;

Updated, thanks!
