From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 18 Apr 2022 15:41:57 +0000
Message-ID: <119132.rc852207873@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc847241203@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc847241203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r852207873
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -7,17 +7,17 @@
>  , git
>  , cmake
>  , nixosTests
> +, srcOverride ? null

No problem, @minijackson
I'd advise poking around and look for other frontend/backend projects which might have some `XXXFrontend` package in the head function.
