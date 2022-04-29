From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Fri, 29 Apr 2022 22:16:52 +0000
Message-ID: <170919.c1113807225@nixpkgs.nixlore.dev>
In-Reply-To: <170919@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#issuecomment-1113807225
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pidfile is hardcoded so i added the option to ./configure to place it at /run/cyrus-master.pid
