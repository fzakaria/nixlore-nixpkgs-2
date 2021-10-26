From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdzk: init at 0.4.2
Date: Tue, 26 Oct 2021 17:47:59 +0000
Message-ID: <143033.rc736783662@nixpkgs.nixlore.dev>
In-Reply-To: <143033.patch.42efb2d484a2@nixpkgs.nixlore.dev>
References: <143033@nixpkgs.nixlore.dev> <143033.patch.42efb2d484a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143033#discussion_r736783662
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mdzk/default.nix b/pkgs/applications/misc/mdzk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  meta = with lib; {
> +    description = "Plain text Zettelkasten based on mdBook";
> +    homepage = "https://github.com/mdzk-rs/mdzk/";
> +    changelog = "https://github.com/mdzk-rs/mdzk/blob/main/CHANGELOG.md";
> +    license = [ licenses.mpl20 ];
> +    maintainers = with maintainers; [

Refactor `maintainers` for a single line. (That is the usual practice.)
