From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add passthru.tests
Date: Tue, 05 Jan 2021 14:28:24 +0000
Message-ID: <108449.c754668771@nixpkgs.nixlore.dev>
In-Reply-To: <108449@nixpkgs.nixlore.dev>
References: <108449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108449#issuecomment-754668771
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that all builds should be started

@ofborg build postgresql_9_5.tests
@ofborg build postgresql_9_6
@ofborg build postgresql_9_6.tests
@ofborg build postgresql_10
@ofborg build postgresql_10.tests
@ofborg build postgresql_11
@ofborg build postgresql_11.tests
@ofborg build postgresql_12
@ofborg build postgresql_12.tests
@ofborg build postgresql_13
@ofborg build postgresql_13.tests
