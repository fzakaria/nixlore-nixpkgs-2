From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: some options aren't working
Date: Mon, 23 May 2022 21:25:26 +0000
Message-ID: <173256.c1135152022@nixpkgs.nixlore.dev>
In-Reply-To: <173256@nixpkgs.nixlore.dev>
References: <173256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173256#issuecomment-1135152022
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see in the module, the files you're looking at are not used. Instead, `postgres.conf` sets the paths to the files used. Can you check its contents?
