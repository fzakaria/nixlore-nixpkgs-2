From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moar: init at 1.10.0
Date: Tue, 15 Nov 2022 15:11:39 +0000
Message-ID: <201280.rc1022915196@nixpkgs.nixlore.dev>
In-Reply-To: <201280.patch.ca7fcd72f41c@nixpkgs.nixlore.dev>
References: <201280@nixpkgs.nixlore.dev> <201280.patch.ca7fcd72f41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201280#discussion_r1022915196
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moar/default.nix b/pkgs/tools/misc/moar/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postInstall = ''
> +    installManPage ./moar.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Nice-to-use pager for humans";
> +    homepage = "https://github.com/walles/moar";
> +    license = licenses.bsd2; # More specifically, BSD2 with views sentence.

Could you add the license similar to [this](https://github.com/NixOS/nixpkgs/blob/b2444828a1a6682a3976d8ab9758b26bca9a7592/lib/licenses.nix#L152-L155)?
