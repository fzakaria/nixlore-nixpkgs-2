From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Wed, 29 Mar 2023 14:52:46 +0000
Message-ID: <223712.c1488780538@nixpkgs.nixlore.dev>
In-Reply-To: <223712@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#issuecomment-1488780538
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  I see that on the PyPi page, the license is listed as GPLv3 and
any later version.  Updated in this pull request.

kannibalox ***@***.***> writes:

> @kannibalox commented on this pull request.
>
>
>
>> +    shtab
> +    inotify
> +    python-box
> +    tomli
> +    tomli-w
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = testers.testVersion { package = pyrosimple; };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://kannibalox.github.io/pyrosimple/";
> +    description = "A rTorrent client and Python 3 fork of the pyrocore tools";
> +    license = licenses.gpl2;
>
> Minor quibble: the license is GPLv3.
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/223712#pullrequestreview-1363016396
> You are receiving this because you authored the thread.
>
> Message ID: ***@***.***>
