From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.25.1 -> 3.25.2
Date: Wed, 08 Feb 2023 20:02:10 +0000
Message-ID: <215366.c1423169599@nixpkgs.nixlore.dev>
In-Reply-To: <215366@nixpkgs.nixlore.dev>
References: <215366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215366#issuecomment-1423169599
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry about it :) `staging` and `staging-next` are really unintuitive. Unfortunately, they are necessary to help with stabilization and to reduce the number of rebuilds: there are a lot of things that need to be recompiled when `cmake` gets updated! You might still wish to submit the 3.25.1 -> 3.25.2 update to `staging`.
