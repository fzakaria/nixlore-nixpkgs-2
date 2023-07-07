From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Fri, 07 Jul 2023 14:00:09 +0000
Message-ID: <231989.c1625461336@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1625461336
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If we merge this without porting gpib, we should also provide some indication to user how to manually load gpib
> 
> Do have suggestions on where to provide this?

you can set the `meta.longDescription = ''''` attribute and describe the steps on how one would do that, this can be removed/shortand once gpib was packaged. 
Otherwise looks good to me and I'm fine with merging without gpib packaged.
