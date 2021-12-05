From: "yoctocell" <yoctocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.0.4 -> 2.0.8
Date: Sun, 05 Dec 2021 10:24:53 +0000
Message-ID: <148590.c986203715@nixpkgs.nixlore.dev>
In-Reply-To: <148590@nixpkgs.nixlore.dev>
References: <148590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148590#issuecomment-986203715
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 04 2021, Sandro wrote:

> @SuperSandro2000 commented on this pull request.
>
>
>
>> @@ -29,6 +29,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://gitlab.com/ttyperacer/terminal-typeracer";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ yoctocell ];
> -    platforms = platforms.x86_64;
> +    platforms = platforms.unix;
>
> This is the default for buildRustPackage and shouldn't be repeated.

OK, noted.  Should I send a follow-up PR to remove this line?
