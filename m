From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at 2.1.2
Date: Fri, 19 Aug 2022 00:18:40 +0000
Message-ID: <187148.rc949697691@nixpkgs.nixlore.dev>
In-Reply-To: <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
References: <187148@nixpkgs.nixlore.dev> <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187148#discussion_r949697691
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tessen/default.nix b/pkgs/applications/misc/tessen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  in ''
> +    patchShebangs $out/bin
> +    wrapProgram $out/bin/tessen --prefix PATH : ${wrapperPath}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ayushnix/tessen";
> +    description = "an interactive menu to autotype and copy pass and gopass data";

Sorry, only just noticed. Could you [capitalise the description](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes), please?
