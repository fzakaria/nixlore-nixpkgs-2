From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesomebump: 5.1 -> 5.1.1
Date: Mon, 21 Sep 2020 15:01:22 +0000
Message-ID: <91040.rc492121180@nixpkgs.nixlore.dev>
In-Reply-To: <91040.patch.816386eda576@nixpkgs.nixlore.dev>
References: <91040@nixpkgs.nixlore.dev> <91040.patch.816386eda576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91040#discussion_r492121180
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "5.1";
> +  version = "5.1.1";
>  
>    src = fetchgit {
>      url = "https://github.com/kmkolasinski/AwesomeBump.git";
> -    rev = "Winx32v${version}";
> -    sha256 = "1c8b9jki0v8kzkvsvyv7q1w3s7j40br6ph15hh2xi0a1mpwckq56";
> +    rev = "Linuxv${version}";

That tag name is really misleading, unfortunately (the Windows and Linux releases are tagged at the same commit). Nothing we can do about that but it threw me for a loop.
