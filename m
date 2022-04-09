From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapt semantics of autopatchelfHook for single files
Date: Sat, 09 Apr 2022 07:08:55 +0000
Message-ID: <166118.r937085042@nixpkgs.nixlore.dev>
In-Reply-To: <166118@nixpkgs.nixlore.dev>
References: <166118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166118#pullrequestreview-937085042
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the change is good, however, I would put a comment there describing why this is needed as, at least to me, it isn't directly apparent when reading the code. Something like "returning the path itself is needed in case it's a file instead of a folder".
