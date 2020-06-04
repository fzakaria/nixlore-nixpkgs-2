From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud19: init at 19.0.0
Date: Thu, 04 Jun 2020 14:29:52 +0000
Message-ID: <89427.c638885727@nixpkgs.nixlore.dev>
In-Reply-To: <89427@nixpkgs.nixlore.dev>
References: <89427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89427#issuecomment-638885727
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've also been observing weird issues with nextcloud where restarting phpfpm-nextcloud helps. For now, I've added the configured nextcloud package and some php stuff as a `restartTrigger` to it, as a workaround.
