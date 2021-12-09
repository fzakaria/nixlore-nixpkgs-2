From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: backport patch to accomodate system library changes in Big Sur
Date: Thu, 09 Dec 2021 15:43:27 +0000
Message-ID: <146477.c989971185@nixpkgs.nixlore.dev>
In-Reply-To: <146477@nixpkgs.nixlore.dev>
References: <146477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146477#issuecomment-989971185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because on master we are updating past 3.9.6. However this ugprade is problematic to backport due to the loop kwarg deprecation that breaks alot of packages.
