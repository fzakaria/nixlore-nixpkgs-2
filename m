From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:59:14 +0000
Message-ID: <210786.rc1070457389@nixpkgs.nixlore.dev>
In-Reply-To: <210786.patch.830c584ccc3e@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev> <210786.patch.830c584ccc3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#discussion_r1070457389
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-maintainer-list/src/main.rs b/maintainers/scripts/format-maintainer-list/src/main.rs
> @@ -0,0 +1,153 @@
> [...]
> +        }
> +
> +        println!("  {name} = {{");
> +
> +        print_key_value("name", info.name);
> +        print_key_value("email", info.email);
> +
> +        println!();

I'm not sure that I like this extra line
