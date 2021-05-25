From: "yokodake" <yokodake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find shared libraries (on master)
Date: Tue, 25 May 2021 15:03:44 +0000
Message-ID: <124368.c847946500@nixpkgs.nixlore.dev>
In-Reply-To: <124368@nixpkgs.nixlore.dev>
References: <124368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124368#issuecomment-847946500
X-GitHub-Login: yokodake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that didn't work.
I just did a work around by retrieving the dependencies' (mesa and libdrm) location from the .drv and set them in `LD_LIBRARY_PATH`
