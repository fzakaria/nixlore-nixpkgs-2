From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Wed, 12 Jul 2023 11:13:57 +0000
Message-ID: <242970.c1632316201@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1632316201
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seem to be some issues with the source build, like the sidebar for opening calendar/chat is missing.

Which, according to the debug console, has something to do with timezones:
![screenshot-2023-07-12-19-06-02](https://github.com/NixOS/nixpkgs/assets/15247171/9d033b6d-394e-4850-a08c-87836460629c)

And `export TZ=UTC` does workaround the issue.
