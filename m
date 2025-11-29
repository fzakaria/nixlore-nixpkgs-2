From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sat, 29 Nov 2025 22:08:29 +0000
Message-ID: <113903.c3591979967@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-3591979967
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was killing session apps as well as system services for me with no explicit configuration. Which was quite annoying, once I explicitly disabled systemd-oomd, the system works much better with earlyoom.
