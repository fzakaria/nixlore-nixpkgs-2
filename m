From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Fri, 04 Aug 2023 16:05:47 +0000
Message-ID: <244893.c1665854871@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#issuecomment-1665854871
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion, some OpenSSL changes between release lines are rather subtle and it should be up to the developer, when to upgrade the main release line at his discretion. So openssl_3 should not just be set to have version 3.1.1 in my opinion.

Not sure about this — who's going to go through packages one by one checking whether they'd be best on 3.0 or 3.1?  We'll have to update the default version at some point anyway, so I don't see why we shouldn't just do it now and avoid having two different versions of OpenSSL 3 in Nixpkgs, since they're supposed to be backwards compatible.
