From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keet: init at 1.2.1
Date: Wed, 04 Jan 2023 02:50:38 +0000
Message-ID: <208507.rc1061099141@nixpkgs.nixlore.dev>
In-Reply-To: <208507.patch.314dc9e82281@nixpkgs.nixlore.dev>
References: <208507@nixpkgs.nixlore.dev> <208507.patch.314dc9e82281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208507#discussion_r1061099141
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/keet/default.nix b/pkgs/applications/networking/instant-messengers/keet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Peer-to-Peer Chat";
> +    homepage = "https://keet.io";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ extends ];
> +    platforms = [ "x86_64-linux" ];

are we sure that only `x86_64` works?
```suggestion
    platforms = platforms.linux;
```
