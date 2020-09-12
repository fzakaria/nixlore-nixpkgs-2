From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 12:01:42 +0000
Message-ID: <97801.c691477514@nixpkgs.nixlore.dev>
In-Reply-To: <97801@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#issuecomment-691477514
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace The PR also removes the `services.xserver.startDbusSession` option since it indeed is obsolete once dbus is socket activated.

@xaverdh Cool, I'll update the PR.
