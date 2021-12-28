From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add missing ifaddr
Date: Tue, 28 Dec 2021 16:13:06 +0000
Message-ID: <152462.rc775979526@nixpkgs.nixlore.dev>
In-Reply-To: <152462.patch.82ddfd7984a7@nixpkgs.nixlore.dev>
References: <152462@nixpkgs.nixlore.dev> <152462.patch.82ddfd7984a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152462#discussion_r775979526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -331,6 +331,7 @@ in with py.pkgs; buildPythonApplication rec {
>      voluptuous
>      voluptuous-serialize
>      yarl
> +    ifaddr

should come after `httpx`
