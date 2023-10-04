From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Wed, 04 Oct 2023 16:22:07 +0000
Message-ID: <258968.c1747243343@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1747243343
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor  The new variant is 3Mb larger:

With utils:
```
513M	/nix/store/pswa9hvssjg11mjk97a2610ayinanijq-uhd-4.4.0.0
```

Without utils:
```
510M	/nix/store/5k6wsnayv7maj1mdwmhrqhir5sawnynz-uhd-4.4.0.0
```

I added this option as a separate package so that people could save themselves the space/bandwidth if they don't need it.  But given that it's a less than 1% increase in size, I wonder if there is an argument for making the `uhd` package include utils by default?
