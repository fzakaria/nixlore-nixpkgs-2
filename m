From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Tue, 12 Apr 2022 07:40:29 +0000
Message-ID: <168327.rc848088484@nixpkgs.nixlore.dev>
In-Reply-To: <168327.rc848040120@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.rc848040120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r848088484
X-GitHub-Login: K900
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

Makes sense. Done.
