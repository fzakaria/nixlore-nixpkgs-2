From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Sat, 10 Dec 2022 16:15:16 +0000
Message-ID: <205478.r1212583343@nixpkgs.nixlore.dev>
In-Reply-To: <205478@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#pullrequestreview-1212583343
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't spot before that ofborg is failing on darwin. I think it'll work if you add `++ lib.optional stdenv.isDarwin Security` to build inputs.
