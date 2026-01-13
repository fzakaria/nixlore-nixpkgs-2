From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add configSource for alertmanager
Date: Tue, 13 Jan 2026 19:50:12 +0000
Message-ID: <259183.c3746237055@nixpkgs.nixlore.dev>
In-Reply-To: <259183@nixpkgs.nixlore.dev>
References: <259183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259183#issuecomment-3746237055
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. I just want to supply a file, without reading it into a string and writing it into another file.
On top of that, I don't like the misuse of `/tmp` and the variable substitution I cannot opt out from. It's too bad this PR have been lingering for so long, I'll consider resubmitting it.
