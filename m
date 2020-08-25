From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSUserEnv to avoid crashing
Date: Tue, 25 Aug 2020 21:29:20 +0000
Message-ID: <96246.c680279391@nixpkgs.nixlore.dev>
In-Reply-To: <96246@nixpkgs.nixlore.dev>
References: <96246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96246#issuecomment-680279391
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer sorry, I'm still not sure I understand. My conception of what's happening:
* Discord is segfaulting in libappindicator, thus crashing
* As part of crashing, it tries to phone home with wget, and fails

It's going to crash either way right?
