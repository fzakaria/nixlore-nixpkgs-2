From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: Clean up
Date: Sat, 23 Jan 2021 15:02:49 +0000
Message-ID: <110599.rc563162561@nixpkgs.nixlore.dev>
In-Reply-To: <110599.rc563160002@nixpkgs.nixlore.dev>
References: <110599@nixpkgs.nixlore.dev> <110599.rc563160002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110599#discussion_r563162561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -48,13 +48,11 @@
>  
>  assert cupsSupport -> cups != null;

I think this is to fail fast on systems that `null` `cups` in overlays or something.
