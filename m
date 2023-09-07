From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-example-tools: init at 4
Date: Thu, 07 Sep 2023 13:25:35 +0000
Message-ID: <253299.c1710148706@nixpkgs.nixlore.dev>
In-Reply-To: <253299@nixpkgs.nixlore.dev>
References: <253299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253299#issuecomment-1710148706
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the first version of this PR also removed some unnecessary dependencies from jack2/libjack2. that bit would've caused a mass rebuild and we removed it for that same reason, so only the package addition remains.
