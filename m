From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: remove pcre as a native build input
Date: Wed, 24 May 2023 20:16:07 +0000
Message-ID: <233830.r1442684421@nixpkgs.nixlore.dev>
In-Reply-To: <233830@nixpkgs.nixlore.dev>
References: <233830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233830#pullrequestreview-1442684421
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

diffoscope shows `libpcre.so.1` isn't being linked / no pcre support

maybe we can do something like https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-1483906663
