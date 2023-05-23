From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.15.3 -> 0.16.3
Date: Tue, 23 May 2023 20:53:29 +0000
Message-ID: <233615.c1560110397@nixpkgs.nixlore.dev>
In-Reply-To: <233615@nixpkgs.nixlore.dev>
References: <233615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233615#issuecomment-1560110397
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. I just tested adding `passthru.updateScript = nix-update-script { };` to make minor updates more convenient and it seems to work well. Should I include that change in this PR?
