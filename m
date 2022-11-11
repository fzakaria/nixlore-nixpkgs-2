From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Fri, 11 Nov 2022 17:06:43 +0000
Message-ID: <200434.rc1020407762@nixpkgs.nixlore.dev>
In-Reply-To: <200434.rc1019705631@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev> <200434.rc1019705631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#discussion_r1020407762
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [AppKit];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/replydev/cotp";
> +    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [davsanchez];
> +    platforms = ["x86_64-linux" "aarch64-darwin"];

These are the ones where I have built and tested. Not sure if it would be good practice to include all without having checked on my own, but I do assume it would work for both `aarch64-linux` and `x86_64-darwin` as well.
