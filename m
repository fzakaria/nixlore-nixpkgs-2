From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Thu, 26 Sep 2024 14:16:21 +0000
Message-ID: <194714.rc1777167776@nixpkgs.nixlore.dev>
In-Reply-To: <194714.rc1776779118@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev> <194714.rc1776779118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r1777167776
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factplusplus/package.nix b/pkgs/by-name/fa/factplusplus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +   meta = with lib; {
> +    description = "Tableaux-based reasoner for expressive Description Logics (DL)";
> +    homepage    = "http://owl.cs.manchester.ac.uk/tools/fact/";
> +    maintainers = [ maintainers.mgttlinger ];
> +    license     = licenses.gpl2Plus;
> +    platforms   = platforms.linux;

I'd prefer to keep the platform linux only as I have patched for linux in the build and have no way of testing other platforms.
