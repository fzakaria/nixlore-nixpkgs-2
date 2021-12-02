From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Julia changes related to the release of 1.7.0
Date: Thu, 02 Dec 2021 01:04:12 +0000
Message-ID: <148170.c984197958@nixpkgs.nixlore.dev>
In-Reply-To: <148170@nixpkgs.nixlore.dev>
References: <148170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148170#issuecomment-984197958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 01 Dec 2021, 7c6f434c wrote:
> 
> @7c6f434c commented on this pull request.
> 
> > @@ -62,19 +61,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "High-level, high-performance dynamic language for technical computing";
> +    description = "High-level, high-performance dynamic language for technical computing.";
> 
> https://nixos.org/manual/nixpkgs/stable/#var-meta-description
> 
> > Don’t include a period at the end.

Well spotted, correcting for both `julia_16-bin` and `julia_17-bin`.
