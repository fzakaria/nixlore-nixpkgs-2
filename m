From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 02:49:36 +0000
Message-ID: <99604.c703368193@nixpkgs.nixlore.dev>
In-Reply-To: <99604@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#issuecomment-703368193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to test the binary, the user MUST create the file $XDG_CONFIG_HOME/cagebreak/config otherwise the program segfaults.

That sounds like a bug. Ideally it could have a settings to default when there are none (and then write those out), but not segfault. We should open a bug.
