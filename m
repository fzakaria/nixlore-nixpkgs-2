From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] place-cursor-at: init at 1.0.1
Date: Thu, 15 Apr 2021 09:21:52 +0000
Message-ID: <118845.c820273141@nixpkgs.nixlore.dev>
In-Reply-To: <118845@nixpkgs.nixlore.dev>
References: <118845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118845#issuecomment-820273141
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you wrap the mkDerivation with justStaticExecutables? Should save on runtime closure possibly.
