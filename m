From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneshot: init at 1.0.1
Date: Mon, 13 Jul 2020 11:04:04 +0000
Message-ID: <92792.rc453570960@nixpkgs.nixlore.dev>
In-Reply-To: <92792.rc453174696@nixpkgs.nixlore.dev>
References: <92792@nixpkgs.nixlore.dev> <92792.rc453174696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92792#discussion_r453570960
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oneshot/default.nix b/pkgs/tools/networking/oneshot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A first-come-first-serve single-fire HTTP server";
> +    homepage = https://github.com/raphaelreyna/oneshot;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edibopp ];
> +    platforms = platforms.linux;

No, I am pretty sure it works on MacOS, as Go apps don't really have much platform-dependent stuff in them. But I don't have any Apple device to test that assumption and thus cautiously left it out. Fine by me to include it despite that.
