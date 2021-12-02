From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Thu, 02 Dec 2021 02:39:56 +0000
Message-ID: <147483.c984239638@nixpkgs.nixlore.dev>
In-Reply-To: <147483@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#issuecomment-984239638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the async_timeout fallout radius is too big and I think it shouldn't have landed before the branch-off. @dotlambda 

Basically I'd need to update home-assistant dependencies to work with async_timeout>=4.0 but then the dependencies are too new for home-assistant itself.
