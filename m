From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 12:26:21 +0000
Message-ID: <190083.c1242718122@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#issuecomment-1242718122
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica In the first step I wanted to keep the semantics the same and only get rid of the bash array code & duplication. Sure it could be moved all the way, thought I’m not really sure using `threading` in python is a good idea. `xe` handles this pretty well, and e.g. also does stuff like forwarding SIGINT correctly.
