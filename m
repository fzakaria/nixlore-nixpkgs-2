From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sat, 08 Aug 2020 06:07:09 +0000
Message-ID: <93457.rc467367960@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465856187@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465856187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467367960
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
> @@ -0,0 +1,335 @@
> [...]
> +    ${etcRule {path="python3.2"; trail="/**";}}
> +    ${etcRule {path="python3.3"; trail="/**";}}
> +    ${etcRule {path="python3.4"; trail="/**";}}
> +    ${etcRule {path="python3.5"; trail="/**";}}
> +    ${etcRule {path="python3.6"; trail="/**";}}
> +    ${etcRule {path="python3.7"; trail="/**";}}
> +    ${etcRule {path="python3.8"; trail="/**";}}
> +    ${etcRule {path="python3.9"; trail="/**";}}

No we don't use `/etc/pythonX.Y`. What kind of system-wide Python configuration could one expect?
