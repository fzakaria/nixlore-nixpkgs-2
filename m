From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers: fix sqlite driver to link with sqlite3
Date: Tue, 09 Jun 2020 06:35:19 +0000
Message-ID: <89879.c641064215@nixpkgs.nixlore.dev>
In-Reply-To: <89879@nixpkgs.nixlore.dev>
References: <89879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89879#issuecomment-641064215
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this change for some of the tools in #89787 to work properly; I can confirm that I've tested this patch and it makes broken things un-broken for me.
