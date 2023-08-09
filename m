From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: fix crash due to GLib error
Date: Wed, 09 Aug 2023 02:17:43 +0000
Message-ID: <247957.c1670556489@nixpkgs.nixlore.dev>
In-Reply-To: <247957@nixpkgs.nixlore.dev>
References: <247957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247957#issuecomment-1670556489
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way for me to test if it's double wrapped? If it is, I can try to fix it

Just `ls -la $out/bin`, if there are something like `.foo-wrapped-wrapped` then it is double wrapped.
