From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Tue, 03 Aug 2021 13:01:16 +0000
Message-ID: <132395.c891827334@nixpkgs.nixlore.dev>
In-Reply-To: <132395@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#issuecomment-891827334
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that I changed the version but actually the deb package was pulled from the tarballs.nixos.org instead because it seemingly only looked at the hash of the package. Now we actually pull version 3.1.1.
