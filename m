From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Tue, 23 May 2023 15:37:50 +0000
Message-ID: <233511.rc1202563598@nixpkgs.nixlore.dev>
In-Reply-To: <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev> <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#discussion_r1202563598
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  passthru.tests = nixosTests.thelounge;
> +
> +  meta = with lib; {
> +    description = "A glossy Matrix collaboration client for the web";
> +    homepage = "https://thelounge.chat";
> +    changelog = "https://github.com/thelounge/thelounge/releases/tag/v${finalAttrs.version}";
> +    maintainers = with maintainers; [ winter ];

you can add me too as a maintainer, no problem
