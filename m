From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Thu, 17 Dec 2020 15:01:00 +0000
Message-ID: <105843.rc545156763@nixpkgs.nixlore.dev>
In-Reply-To: <105843.rc535842579@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.rc535842579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r545156763
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # which fixes all files in src, but not in UnitTests++
> +  patches = [ ./cpp17-fix-a46708.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "QuickFIX C++ Fix Engine Library";
> +    homepage = "http://www.quickfixengine.org";
> +    license = stdenv.lib.licenses.free; # similar to BSD 4-clause
> +    maintainers = with maintainers; [ bhipple ];

I'm OK maintaining this -- though help is of course welcome :)
