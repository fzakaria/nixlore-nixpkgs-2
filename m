From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Thu, 02 Feb 2023 13:36:01 +0000
Message-ID: <206559.rc1094540359@nixpkgs.nixlore.dev>
In-Reply-To: <206559.rc1094238635@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.rc1094238635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1094540359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -40,51 +39,79 @@ in
> [...]
>      machine.send_key("ret")
>  
> -    machine.screenshot("MuseScore2")
> +    machine.screenshot("MuseScore4")
>  
>      # Wait until PDF is exported
> -    machine.wait_for_file("/root/Documents/MuseScore3/Scores/Untitled.pdf")
> +    # machine.wait_for_file("/root/Documents/MuseScore4/Scores/Untitled score.pdf")

> It works! [a67f3fc](https://github.com/NixOS/nixpkgs/commit/a67f3fcbc3cfb4640df6feb75f1878ffd5f68a02)

Pushed!
