From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 05 Dec 2022 09:25:02 +0000
Message-ID: <192285.rc1039344339@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1039111065@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1039111065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1039344339
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +  passthru = {
> +    tests = with nixosTests; { inherit akkoma akkoma-confined; };
> +    inherit mixNixDeps;
> +  };
> +
> +  meta = with lib; {
> +    description = "ActivityPub microblogging server";
> +    homepage = "https://akkoma.dev";

Thanks. That site appears to be new. I’ll replace it.
