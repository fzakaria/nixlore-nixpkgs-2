From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains IDE's segfault whith font ligatures enabled
Date: Wed, 14 Apr 2021 08:54:02 +0000
Message-ID: <119308.c819352708@nixpkgs.nixlore.dev>
In-Reply-To: <119308@nixpkgs.nixlore.dev>
References: <119308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119308#issuecomment-819352708
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this issue by reverting this commit https://github.com/NixOS/nixpkgs/commit/af45b82a3770c1855b6fbb3d2d9fb325842f8d01 where jetbrains-jdk was updated from 11.0.7-b64 to 11.0,10.b37. @edwtjo how should we go further with this? ~~Revert this commit on master?~~

It seems like this issue is solved in the latest release.
