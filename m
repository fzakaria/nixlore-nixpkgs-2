From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:42:06 +0000
Message-ID: <163009.r903534048@nixpkgs.nixlore.dev>
In-Reply-To: <163009@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#pullrequestreview-903534048
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the services hardenings look good like that. if binding device paths is really necessary we should account for that in the module itself though, otherwise it's too easy to misconfigure something.
