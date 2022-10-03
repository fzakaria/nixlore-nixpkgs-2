From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Mon, 03 Oct 2022 20:27:49 +0000
Message-ID: <186316.c1265995318@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1265995318
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-10-03 21:56:13)
> The update script should handle everything or nothing because
> otherwise this will be forgotten.

Should we remove "generate.sh" then?

It's essentially just running "wget" to download the latest
"package.json".
