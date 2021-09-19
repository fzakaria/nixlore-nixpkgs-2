From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Typora
Date: Sun, 19 Sep 2021 22:05:40 +0000
Message-ID: <138329.c922544092@nixpkgs.nixlore.dev>
In-Reply-To: <138329@nixpkgs.nixlore.dev>
References: <138329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138329#issuecomment-922544092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "anti-user encryption"?

base64 encoded binary garbage for the human eye

> Why does it refuses to start?

Because they encrypt the node.asar file and put an anti tamper protection into it. If you try to start an updated version it exits immediately with a message that you tempered with the package. If you can circumvent it feel free to re-add it.
