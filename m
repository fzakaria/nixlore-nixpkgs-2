From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Sat, 12 Jun 2021 06:54:20 +0000
Message-ID: <126593.c860010617@nixpkgs.nixlore.dev>
In-Reply-To: <126593@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#issuecomment-860010617
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would specifying only xorg in the arguments and then using xorg.fonttosfnt etc. be better? 

It seems there is no significant difference between the two. Based on the number of packages in Nixpkgs, directly pulling in `xorg` seems the preferred solution.
