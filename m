From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 09:28:26 +0000
Message-ID: <210685.rc1090365759@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089815781@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089815781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090365759
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,23 @@
> +# Julia {#sec-julia}
> +
> +### Installing Julia Packages {#sssec-installing-julia-packages}
> +
> +Most Julia compilers available in Nixpkgs have a passthru attribute

When I wrote this, one compiler was broken. It has now been fixed and I've added the `passthru`. I'll update the sentence.
