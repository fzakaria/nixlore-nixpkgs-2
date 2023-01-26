From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 26 Jan 2023 01:27:13 +0000
Message-ID: <211341.rc1087351799@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1087350150@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1087350150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1087351799
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "High-quality network audio streaming";
> +    homepage = "https://sonobus.net/";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = with maintainers; [ PowerUser64 ];
> +  platforms  = platforms.unix;

Good idea, thanks for the tip!
