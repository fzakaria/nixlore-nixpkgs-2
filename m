From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psw: init at 0.1.2
Date: Mon, 11 Jan 2021 03:39:19 +0000
Message-ID: <108986.rc554675134@nixpkgs.nixlore.dev>
In-Reply-To: <108986.rc554670489@nixpkgs.nixlore.dev>
References: <108986@nixpkgs.nixlore.dev> <108986.rc554670489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108986#discussion_r554675134
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/psw/default.nix b/pkgs/tools/misc/psw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoSha256 = "1w18rym0xnjk7vhrb2dc4cvhg659zbq5d2153gw2snxcbs7gh7r1";
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line tool to write random bytes to stdout";
> +    homepage = "https://github.com/Wulfsta/psw";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = with maintainers; [ wulfsta ];

It should work on Darwin, but I don't have the hardware to test. Added for Linux until that can be done.
