From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add audio subtest
Date: Sat, 31 Oct 2020 19:02:32 +0000
Message-ID: <102249.rc515528320@nixpkgs.nixlore.dev>
In-Reply-To: <102249.rc515527951@nixpkgs.nixlore.dev>
References: <102249@nixpkgs.nixlore.dev> <102249.rc515527951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102249#discussion_r515528320
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -11,26 +11,99 @@ import ./make-test-python.nix ({ pkgs, esr ? false, ... }: {
> [...]
>      };
>  
>    testScript = ''
> +      def record_audio(machine: Machine) -> None:
> +          """
> +          Start recording machine audio.
> +          """
> +          machine.systemctl("start audio-recorder")

That whould be cool, I'll look into into because I have never created one.
