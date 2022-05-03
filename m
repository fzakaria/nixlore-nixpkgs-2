From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hopper: 4.5.29 -> 5.5.3; libffi_3_3: init
Date: Tue, 03 May 2022 18:48:16 +0000
Message-ID: <169857.rc864090682@nixpkgs.nixlore.dev>
In-Reply-To: <169857@nixpkgs.nixlore.dev>
References: <169857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169857#discussion_r864090682
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/7.nix b/pkgs/development/libraries/libffi/7.nix
> @@ -0,0 +1,69 @@
> [...]
> +      language.  The libffi library really only provides the lowest,
> +      machine dependent layer of a fully featured foreign function
> +      interface.  A layer must exist above libffi that handles type
> +      conversions for values passed between the two languages.
> +    '';
> +    homepage = "http://sourceware.org/libffi/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ matthewbauer ];

cc @matthewbauer are you willing to maintain this?
