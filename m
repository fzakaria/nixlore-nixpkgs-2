From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Wed, 03 Nov 2021 21:57:43 +0000
Message-ID: <144134.c960178563@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-960178563
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont like adding yet another attribute when we have wrapperFlags already available. New behavior removes some impurity so it should be fixed for everything, you can mention the change in the release notes if that bothers you.
If you add "--clean" to the default args in makeNeovimConfig, that should propagate everywhere and be fine (I will test before merge though).
