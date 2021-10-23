From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 04:13:00 +0000
Message-ID: <119110.c950054708@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-950054708
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two items for discussion. One of them is the secrets, and it would good to get it resolved. The "blessed" way to do secrets in systemd is with LoadCredententials. I've included an example.

The other point regarding using a RuntimeDir would be good but it's not a matter of life and death.
Let me know if anything doesn't make sense.

(Regarding LoadCredentials, yes this is not well documented, I'm going through a PR at the moment to try to document this better).
