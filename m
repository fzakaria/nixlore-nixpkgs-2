From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Wed, 26 May 2021 12:00:21 +0000
Message-ID: <124299.c848709841@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848709841
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed QMapShack. It was actually a problem with PROJ's CMake stuff: https://github.com/OSGeo/PROJ/issues/2731.

It seems like there are some issues with PROJ's tests on Darwin. I guess it has to do with the Darwin sandbox. Can someone with macOS system look into that?
