From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Tue, 09 Mar 2021 01:56:03 +0000
Message-ID: <104712.c793260686@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#issuecomment-793260686
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if `SecLists` really fits as a "wordlist", as it contains various payloads and stuff, which aren't "wordlists" in a strict sense. It contains a folder `Passwords` which would match the sense "wordlist", but the rest, in large parts ( I haven't looked into everything) doesn't. SecLists should be probably split into different outputs, or the scope reduced (e.g. only some subdirectories exported).
