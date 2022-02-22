From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unhandled exception in Pinta 2.0.2 at launch
Date: Tue, 22 Feb 2022 14:00:29 +0000
Message-ID: <161373.c1047825566@nixpkgs.nixlore.dev>
In-Reply-To: <161373@nixpkgs.nixlore.dev>
References: <161373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161373#issuecomment-1047825566
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone show me the contents of the `share` directory inside the package? It should have a `tool-move` directory/file somewhere, inside the icons directory (I don't remember the exact path). If this is missing, this is probably the issue.
