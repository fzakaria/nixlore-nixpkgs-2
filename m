From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzupdate: timezone is not available on your operating system
Date: Mon, 02 Dec 2024 16:40:32 +0000
Message-ID: <127984.c2512088816@nixpkgs.nixlore.dev>
In-Reply-To: <127984@nixpkgs.nixlore.dev>
References: <127984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127984#issuecomment-2512088816
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about it, but I thought I was the only one using this service, because it seems it was broken for a while and no body noticed (see #343748), so I wasn't sure I'll get approvals from others. Also, I'm not sure that there is enough meat for the module to wrap - the timer's configuration is pretty trivial once you have the Systemd service setup.

I think I'll close this 3 years old issue, as the OP seem to got satisfied, and even you got convinced that the Systemd service's existence is justified.
