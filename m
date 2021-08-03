From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 03 Aug 2021 17:58:40 +0000
Message-ID: <130089.rc681982442@nixpkgs.nixlore.dev>
In-Reply-To: <130089.rc681917920@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.rc681917920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r681982442
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/re3/base.nix b/pkgs/games/re3/base.nix
> @@ -0,0 +1,68 @@
> [...]
> +      target_link_libraries(\''${EXECUTABLE} PRIVATE \''${X11_LIBRARIES})
> +    EOF
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source project reverse-engineering Grand Theft Auto";
> +    homepage = "https://github.com/GTAmodding/re3";
> +    license = licenses.free;

> We don't feel like we're in a position to give this code a license.
> The code should only be used for educational, documentation and modding purposes.
> We do not encourage piracy or commercial use.
> Please keep derivate work open source and give proper credit.

that is very imprecise, but I feel like this is free software
