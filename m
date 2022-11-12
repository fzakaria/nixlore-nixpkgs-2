From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Sat, 12 Nov 2022 03:56:40 +0000
Message-ID: <200379.rc1020670606@nixpkgs.nixlore.dev>
In-Reply-To: <200379.rc1020667905@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev> <200379.rc1020667905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#discussion_r1020670606
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru.tests = nixosTests.crater;
> +
> +  meta = with lib; {
> +    description = "Free & Open Source Invoice App for Freelancers & Small Businesses";
> +    license = licenses.aal ;
> +    homepage = "https://craterapp.com";
> +    maintainers = with maintainers; [ matthewcroughan onny ];

Probably not anymore as I don't use it, and think it's buggy and hard to maintain. I'd say take me off this nightmare software :D
