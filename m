From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 12:53:32 +0000
Message-ID: <210894.c1383143557@nixpkgs.nixlore.dev>
In-Reply-To: <210894@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#issuecomment-1383143557
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ofborg is throwing `utimensat`-related errors. Is there an option like `ac_cv_func_utimensat` to disable it on x86_64-darwin?
