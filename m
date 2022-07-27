From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: Fix statedirectory issue after upgrade
Date: Wed, 27 Jul 2022 16:18:12 +0000
Message-ID: <182744.c1196969756@nixpkgs.nixlore.dev>
In-Reply-To: <182744@nixpkgs.nixlore.dev>
References: <182744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182744#issuecomment-1196969756
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, the webroot won't be updated and those assets will probably change on updates as well. Is the webroot supposed to be edited? We might be better off patching Owncast to search for static and webroot in the store path.
