From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frawk: init at 0.4.6
Date: Thu, 29 Sep 2022 15:23:20 +0000
Message-ID: <192964.rc983690520@nixpkgs.nixlore.dev>
In-Reply-To: <192964.rc980501107@nixpkgs.nixlore.dev>
References: <192964@nixpkgs.nixlore.dev> <192964.rc980501107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192964#discussion_r983690520
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frawk/default.nix b/pkgs/tools/text/frawk/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A small programming language for writing short programs processing textual data";
> +    homepage = "https://github.com/ezrosent/frawk";
> +    license = with licenses; [ mit /* or */ asl20 ];
> +    maintainers = with maintainers; [ figsoda ];
> +    platforms = platforms.x86;

I meant to say 32 bit x86 support
