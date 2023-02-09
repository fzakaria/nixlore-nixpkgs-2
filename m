From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE, unable to read dark/light color scheme preference
Date: Thu, 09 Feb 2023 19:39:06 +0000
Message-ID: <202810.c1424714240@nixpkgs.nixlore.dev>
In-Reply-To: <202810@nixpkgs.nixlore.dev>
References: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810#issuecomment-1424714240
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it will be of any help, but dump and compare `systemctl --user` and/or `systemctl --user status` from when it works, and when it doesn't. Might be a pain to `diff` (mechanically), but maybe there will be clues about a service that failed to launch or exited abnormally?
