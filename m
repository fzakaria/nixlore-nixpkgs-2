From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleport 6.1.2 -> 6.1.3 + patch
Date: Mon, 03 May 2021 11:34:59 +0000
Message-ID: <120740.c831203047@nixpkgs.nixlore.dev>
In-Reply-To: <120740@nixpkgs.nixlore.dev>
References: <120740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120740#issuecomment-831203047
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're installing `tsh` into $out as well, we should probably continue to wrap it, or it'll be confusing.
