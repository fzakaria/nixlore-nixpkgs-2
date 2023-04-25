From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Tue, 25 Apr 2023 22:38:14 +0000
Message-ID: <226584.c1522508062@nixpkgs.nixlore.dev>
In-Reply-To: <226584@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#issuecomment-1522508062
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rats. Of course once you merge it I find an issue. The order of the sections in the ini file matters with stargazer. So the order they're listed in in the user's confiug needs to be preserved. @AndersonTorres any ideas? I assume that means routes needs to be a list instead of a set.
