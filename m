From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Sat, 16 Apr 2022 12:11:10 +0000
Message-ID: <168327.rc851621481@nixpkgs.nixlore.dev>
In-Reply-To: <168327.patch.2a054da32988@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev> <168327.patch.2a054da32988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#discussion_r851621481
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

We shouldn’t introduce a new stdlib function in an unrelated commit.
