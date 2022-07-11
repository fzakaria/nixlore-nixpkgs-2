From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: Support `no-deprecated` & `no-tests`
Date: Mon, 11 Jul 2022 08:04:10 +0000
Message-ID: <180611.c1180088494@nixpkgs.nixlore.dev>
In-Reply-To: <180611@nixpkgs.nixlore.dev>
References: <180611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180611#issuecomment-1180088494
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, in your first commit you introduce the no-deprecated option at the end of the options list, but then in a later commit you move it.  Could you please modify your commits so that it's introduced in your preferred location from the start?  Otherwise it's pointlessly adding an extra cycle to somebody trying to use `git blame` in future.
