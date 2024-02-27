From: "lhanson" <lhanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Tue, 27 Feb 2024 15:33:29 +0000
Message-ID: <259147.c1966829318@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1966829318
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, it's working by using the unstable version

The fundamental problem is that unstable only happens to work at the moment because nixpkgs and the downloadable Postman artifact are in sync. As soon as Postman releases an update, unstable breaks again.
