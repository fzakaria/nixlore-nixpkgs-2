From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Tue, 23 Feb 2021 16:07:05 +0000
Message-ID: <104712.rc581169484@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc580041928@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc580041928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r581169484
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +let
> +  shared = "nmap.lst";
> +
> +in stdenv.mkDerivation {
> +  pname = "nmap.lst";
> +  version = "unstable-2020-10-19";

Oh wow, I am just learning about the `nmap` license update...

As for the list of passwords, it does not seem to have been updated (prior to the license change) since 2012! So IMHO, we can go with the `free` version.

I updated the commit (and related sha), to specifically pin a commit prior to the license change.
