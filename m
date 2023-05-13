From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettierd: init at 0.23.3
Date: Sat, 13 May 2023 21:36:27 +0000
Message-ID: <231712.r1425464990@nixpkgs.nixlore.dev>
In-Reply-To: <231712@nixpkgs.nixlore.dev>
References: <231712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231712#pullrequestreview-1425464990
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this and it worked, so I'm not 100% sure why ofborg eval is failing (actually I am not sure why it is working on my machine), I think to package a node module like this you need to provide the hash to the deps, like explained in here : https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md
