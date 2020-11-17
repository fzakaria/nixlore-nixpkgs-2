From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 82.0.3 -> 83.0
Date: Tue, 17 Nov 2020 20:38:38 +0000
Message-ID: <104051.c729193175@nixpkgs.nixlore.dev>
In-Reply-To: <104051@nixpkgs.nixlore.dev>
References: <104051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104051#issuecomment-729193175
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand, do those patches not apply? That commit is them updating to 83.0, so we're in sync?

We can try pulling them in and this time it might work.. I just do not want to be in a situation where we can not update because people think that pipewire support we had enabled is a promised feature. We can't promise it. I'm pretty sure I wrote about that in the pipewire support PR.

Also we can't test if it still works with the new tests unless someone tests manually which makes it really not attractive.
