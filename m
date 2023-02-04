From: "christoph-cullmann" <christoph-cullmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add JPEG XL support
Date: Sat, 04 Feb 2023 19:45:55 +0000
Message-ID: <214520.c1416835168@nixpkgs.nixlore.dev>
In-Reply-To: <214520@nixpkgs.nixlore.dev>
References: <214520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214520#issuecomment-1416835168
X-GitHub-Login: christoph-cullmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look!

> diff looks reasonable. can you adjust the commit message to match contributing.md?

I altered it now to

plasma5Packages.kimageformats: enable JPEG XL

mirroring the last commit to this file

> 
> also, (how) did you test this?

I am new to the package stuff here, I only tested that adding this library dependency to my lorri env for KDE development did properly allow to have the stuff being used in my kf5 branch builds.
