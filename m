From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Tue, 19 Apr 2022 16:28:18 +0000
Message-ID: <169322.c1102852269@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1102852269
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the bug report and ping.

[This](https://github.com/pallets/jinja/issues/1627) seems to be culprit. 

The [new version](https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_6_8.html) of pgadmin4 seems to have addressed the issue [here](https://redmine.postgresql.org/issues/7269). 

I'll update the pgadmin4 package and see if the error persists.
