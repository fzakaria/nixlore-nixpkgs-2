From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Fri, 26 May 2023 09:21:37 +0000
Message-ID: <233994.c1564086654@nixpkgs.nixlore.dev>
In-Reply-To: <233994@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#issuecomment-1564086654
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.  However "with" statements are considered ambiguous by some,
and I think it's better to use the alternatives as stated in the
following pages:

https://web.archive.org/web/20221113170255/https://nix.dev/anti-patterns/language
https://toraritte.github.io/posts/2020-08-15-with-considered-harmful.html
https://github.com/NixOS/nix/issues/490

What do you think?

"ofborg[bot]" ***@***.***> writes:

> @ofborg[bot] requested your review on: NixOS/nixpkgs#233994 pyrosimple: 2.7.0 -&gt; 2.8.0.
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/233994#event-9347369609
> You are receiving this because your review was requested.
>
> Message ID: ***@***.***>
