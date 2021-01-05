From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add passthru.tests
Date: Tue, 05 Jan 2021 14:23:05 +0000
Message-ID: <108449.c754665682@nixpkgs.nixlore.dev>
In-Reply-To: <108449@nixpkgs.nixlore.dev>
References: <108449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108449#issuecomment-754665682
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm well, looks like ofborg doesn't actually know the package list, let's ask for them all

@ofborg build postgresql_9_5 postgresql_9_5.tests postgresql_9_6 postgresql_9_6.tests postgresql_10 postgresql_10.tests postgresql_11 postgresql_11.tests postgresql_12 postgresql_12.tests postgresql_13 postgresql_13.tests
