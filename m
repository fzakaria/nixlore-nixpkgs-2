From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod: add reasonable timeout to nm-wait or users get stuck
Date: Mon, 07 Nov 2022 12:39:53 +0000
Message-ID: <199885.c1305548675@nixpkgs.nixlore.dev>
In-Reply-To: <199885@nixpkgs.nixlore.dev>
References: <199885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199885#issuecomment-1305548675
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Good that you point this out. I did never encounter even any script for that service, so it looked like a no-op to me anyway. Will grep for `nm-online` to see if it's there at all.

In my instance, it appeared to be hanging forever, but maybe thay was coincidential for the graphic target not starting up and a log display faux amis.

In any case, if the laptop is not connected to the internet and started up, 10s is far more reqsonable UX than 30s
