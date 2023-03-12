From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Cannot save or export patch
Date: Sun, 12 Mar 2023 20:14:56 +0000
Message-ID: <209754.c1465289562@nixpkgs.nixlore.dev>
In-Reply-To: <209754@nixpkgs.nixlore.dev>
References: <209754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209754#issuecomment-1465289562
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chakravala Thank you! That looks very much like the issue.

Now, either I don't know how to make that xdg-desktop-portal work on NixOS, or it doesn't solve the issue. I have tried turning on the `xdg.portal.enable` config option as well as 'enabling' the `xdg-desktop-portal` systemd unit as devised in the documentation linked.

Cardinal itself does not output anything when clicking the save buttons, so I should probably take that issue upstream, even if just to get some debug info added.
