From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uniscribe: init at 1.7.0
Date: Tue, 26 Oct 2021 13:18:23 +0000
Message-ID: <142990.rc736530367@nixpkgs.nixlore.dev>
In-Reply-To: <142990.patch.53a00ea51bbd@nixpkgs.nixlore.dev>
References: <142990@nixpkgs.nixlore.dev> <142990.patch.53a00ea51bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142990#discussion_r736530367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uniscribe/default.nix b/pkgs/tools/text/uniscribe/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "uniscribe";
> +
> +  meta = {
> +    description = "Explains  Unicode characters/code points: Displays their name, category, and shows compositions";
> +    homepage = "https://github.com/janlelis/uniscribe";
> +    license = lib.licenses.mit;
> +    maintainers = [];

That needs to be set.
