From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0bfb499
Date: Wed, 10 Jun 2020 12:20:41 +0000
Message-ID: <90035.rc438078132@nixpkgs.nixlore.dev>
In-Reply-To: <90035.rc438077851@nixpkgs.nixlore.dev>
References: <90035@nixpkgs.nixlore.dev> <90035.rc438077851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90035#discussion_r438078132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/red/default.nix b/pkgs/tools/admin/red/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0i8f8ih3z97zzbkjkwy4y8z75izm1fscq0rr1g77q7z3kz1lrgrx";
> +  };
> +
> +  modSha256 = "0640x6p5hi7yp001cw13z5a17bi9vgd3gij5fxa1y06d3848cv7l";
> +
> +  meta = {
> +    description = "Terminal log analysis tools";
> +    homepage = https://github.com/analysis/red;

Also unquoted URLs are being phased out: https://github.com/NixOS/rfcs/pull/45
