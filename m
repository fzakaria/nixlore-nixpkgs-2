From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Tue, 21 Feb 2023 16:29:54 +0000
Message-ID: <217424.c1438771762@nixpkgs.nixlore.dev>
In-Reply-To: <217424@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#issuecomment-1438771762
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bart Brouns ***@***.***> writes:

> @magnetophon commented on this pull request.
>
>
>
>> @@ -13,13 +13,13 @@ assert withGtk3 -> gtk3 != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "carla";
> -  version = "2.5.1";
> +  version = "unstable-2023-02-12";
>
> Did https://github.com/falkTX/Carla/releases/tag/v2.5.3 not work?
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/217424#pullrequestreview-1307768463
> You are receiving this because you authored the thread.
>
> Message ID: ***@***.***>

Zrythm 1.0.0-alpha.28.1.3 needs clap from Carla
https://github.com/falkTX/Carla/tree/main/source/includes/clap to
successfully build.

Carla has not yet released clap on a stable release including 2.5.3,
only on unstable/main as of now.
