From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criterion: 2.3.3 -> 2.4.1, used prebuilt packge
Date: Sat, 16 Jul 2022 21:54:23 +0000
Message-ID: <181765.c1186302554@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765#issuecomment-1186302554
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What does it mean and why not fix that instead?
> 
> The include directory of the library could not be found by a C compiler. Using prebuilt library and headers fixes that issue and updates the software.
> 
> > Also, this breaks non-Linux systems which were supported before. (but doesn't change the supported list) 
> 
> My mistake here, there is no reason that it would break non Linux systems.

That's not a very good fix. Have you considered adding a patch to the build files instead, or filing an upstream bug? Binary releases can lead to many more issues than they fix.

It's night time where I live, I'll look into a fix tomorrow.
