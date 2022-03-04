From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decentr: init at 1.1.4
Date: Fri, 04 Mar 2022 16:12:52 +0000
Message-ID: <160030.rc819705147@nixpkgs.nixlore.dev>
In-Reply-To: <160030.rc819692769@nixpkgs.nixlore.dev>
References: <160030@nixpkgs.nixlore.dev> <160030.rc819692769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160030#discussion_r819705147
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/decentr/default.nix b/pkgs/applications/networking/browsers/decentr/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +    # Bypass upstream wrapper which suppresses errors
> +    $out/opt/decentr.org/decentr-unstable/decentr --version
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://decentr.org/";
> +    #  TODO: Refactor everything below. I copied this from Brave Browser's.
> +    description = "Browse to earn";

Done!
