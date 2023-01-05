From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Thu, 05 Jan 2023 22:55:13 +0000
Message-ID: <204031.c1372895666@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1372895666
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've extracted the `binPath` into it's own variable and updated WebCord. Based on patch notes, WebCord on Electron 22 should be working so I've bumped that as well. If there are any issues with that, I'll downgrade Electron again.
