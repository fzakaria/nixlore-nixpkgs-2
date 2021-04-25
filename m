From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: fix download URL
Date: Sun, 25 Apr 2021 18:56:07 +0000
Message-ID: <120614.c826372299@nixpkgs.nixlore.dev>
In-Reply-To: <120614@nixpkgs.nixlore.dev>
References: <120614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120614#issuecomment-826372299
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, Sage is broken on master (probably due to the FLINT upgrade that happened a week ago). #116365 will unbreak it. Sage 9.3 ships with mpfi 1.5.2, but I don't think upgrading to 1.5.4 will be a big problem. If it is we can deal with it on the Sage side. Thanks for the heads-up!
