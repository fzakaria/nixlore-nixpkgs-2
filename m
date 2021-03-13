From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatcam.x86_64-linux is broken
Date: Sat, 13 Mar 2021 01:19:29 +0000
Message-ID: <116124.c797840852@nixpkgs.nixlore.dev>
In-Reply-To: <116124@nixpkgs.nixlore.dev>
References: <116124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116124#issuecomment-797840852
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't paying attention when I was trying to bisect this. The error is in `python38Packages.Rtree`, Flatcam just depends on it.
