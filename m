From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Tue, 23 Jan 2024 21:28:46 +0000
Message-ID: <179301.c1906948333@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1906948333
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all systems support both getrandom and getentropy. Please enable only for Linux and only for botan2 (not botan 2 + 3). Botan 3 enables this by default on supported platforms.
