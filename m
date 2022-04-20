From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 20 Apr 2022 15:51:08 +0000
Message-ID: <168327.rc854299326@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc851621481@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc851621481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r854299326
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -126,6 +126,20 @@ rec {
> [...]
> +
> +     Type: repeat :: string -> int -> string
> +
> +     Example:
> +       repeat "A" 3
> +       => "AAA"
> +  */
> +  repeat =

A separate PR sounds reasonable. But even just having a separate commit is better than bunching a new library function with some other changes.
