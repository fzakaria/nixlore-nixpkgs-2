From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord,mailspring: mark as insecure (CVE-2023-4863)
Date: Fri, 24 Nov 2023 14:59:30 +0000
Message-ID: <258217.c1825789622@nixpkgs.nixlore.dev>
In-Reply-To: <258217@nixpkgs.nixlore.dev>
References: <258217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258217#issuecomment-1825789622
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct, though it's only a matter of time until this comes back to being insecure: Electron 22.x is EOL since October 10th and is not receiving any more security updates. See https://www.electronjs.org/docs/latest/tutorial/electron-timelines

Actually, it might already be insecure - since the Electron devs aren't tracking CVEs anymore for it, it's anyone's guess.
