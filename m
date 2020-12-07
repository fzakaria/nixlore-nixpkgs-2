From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 07 Dec 2020 08:42:44 +0000
Message-ID: <89775.rc537323682@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537323682
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,107 @@
> [...]
> +      tools = "26.1.1";
> +      platformTools = "30.0.5";
> +      buildTools = "30.0.2";
> +      ndk = "21.3.6528147";
> +      cmake = "3.10.2";
> +    };
> +
> +    platforms = ["23" "24" "25" "26" "27" "28" "29"];

In my project I had to remove every platform but `30` or it would not find `android-30`. This is the project I tested: https://github.com/home-assistant/android Has this occurred to you?
