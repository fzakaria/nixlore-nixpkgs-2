From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] `postgresqlTestHook`: init
Date: Mon, 18 Apr 2022 10:00:03 +0000
Message-ID: <168932.c1101278494@nixpkgs.nixlore.dev>
In-Reply-To: <168932@nixpkgs.nixlore.dev>
References: <168932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168932#issuecomment-1101278494
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if testing in done in a separate derivation

Normally it doesn't have to be, but it'd be equally useful in a `passthru.tests` check.
