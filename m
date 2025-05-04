From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Sun, 04 May 2025 02:10:29 +0000
Message-ID: <167076.c2848909728@nixpkgs.nixlore.dev>
In-Reply-To: <167076@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#issuecomment-2848909728
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that I'm not using `tusd` at all myself, as I implemented the TUS protocol directly into our server (in a way that I consider better than `tusd` because it's atomic without locks when saving to the local file system).

But I still think it makes sense to have the reference implementation in nixpkgs.
