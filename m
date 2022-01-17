From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Mon, 17 Jan 2022 11:33:58 +0000
Message-ID: <155207.c1014423193@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1014423193
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we were assuming that clamd and freshclam would be decoupled anyway (because that does sound like a big improvement), putting restart logic into freshclam would only be to get updates quicker than however long at takes for the timer to fire again. might even make sense to make the timer persistent, if it isn't already?
