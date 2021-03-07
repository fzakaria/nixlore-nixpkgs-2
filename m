From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Sun, 07 Mar 2021 01:11:54 +0000
Message-ID: <115265.rc588954277@nixpkgs.nixlore.dev>
In-Reply-To: <115265.rc588910202@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.rc588910202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r588954277
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tilix/default.nix b/pkgs/applications/terminal-emulators/tilix/default.nix
> @@ -16,17 +16,18 @@
> [...]
> +  version = "1.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "gnunn1";
>      repo = "tilix";
> -    rev = "ffcd31e3c0e1a560ce89468152d8726065e8fb1f";
> -    sha256 = "1bzv7xiqhyblz1rw8ln4zpspmml49vnshn1zsv9di5q7kfgpqrgq";
> +    rev = "${version}";

I am happy to close https://github.com/NixOS/nixpkgs/pull/115133
I am not sure who is working on what.
I just need one or two (preferably all 3) working D compilers, (dub and dub2nix for the time being) in relation to the things that burns my D related time on Nix*.
D needs as wide and active a Nix* community as possible. Let me give a shout of thanks to @i077 who has been an active contributor in the earlier related pull requests, and make sure that he is apprised of what is happening here. @i077 again thank you very much ... looks as though there is and will be more to be done in future ... look forward to hearing you
