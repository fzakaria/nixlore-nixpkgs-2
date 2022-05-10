From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Tue, 10 May 2022 01:55:01 +0000
Message-ID: <171473.c1121780700@nixpkgs.nixlore.dev>
In-Reply-To: <171473@nixpkgs.nixlore.dev>
References: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473#issuecomment-1121780700
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some more digging and it looks like the issue is that we actually need the luaEnv wrapper to be a binary wrapper but I'm out of my depth with that package and it will take me some time to figure it out. If someone wanted to assist I can provide a Darwin M1 platform to test on if they can guide me through where I should be making changes.
