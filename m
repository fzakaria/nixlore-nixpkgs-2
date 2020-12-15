From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 18:34:01 +0000
Message-ID: <106888.c745482111@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-745482111
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The license situation is definitely confusing to me; Arch has the package license as GPL even though it includes OptiX, the official Blender binaries are built with OptiX support, and I recall [this tweet](https://twitter.com/tonroosendaal/status/1064565873913020417) which says:~~
> ~~Optix is now compatible with GPL, a well integrated version for Cycles is being worked on.~~

~~That said, being "compatible with" GPL doesn't mean it _is_ GPL, and so I'm not sure what all of this means for the package license.~~

Edit: reading the license comment at the top of the headers, they definitely seem to be unfree, so it seems like @veprbl is right.
