From: "halfdrie" <halfdrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Fri, 29 Sep 2023 13:23:27 +0000
Message-ID: <258030.c1740892124@nixpkgs.nixlore.dev>
In-Reply-To: <258030@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#issuecomment-1740892124
X-GitHub-Login: halfdrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to go wrong with output evaluation of the frontend, but I do not understand what. The frontend should not be part of the final output anyway because it will be bundled inside of the backend...
