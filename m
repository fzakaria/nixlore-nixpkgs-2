From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: cant play videos
Date: Tue, 06 Jun 2023 16:52:27 +0000
Message-ID: <221102.c1579127772@nixpkgs.nixlore.dev>
In-Reply-To: <221102@nixpkgs.nixlore.dev>
References: <221102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221102#issuecomment-1579127772
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, but videos work if setting `WEBKIT_DISABLE_COMPOSITING_MODE=1` before launching epiphany, I think this issue has to do with nvidia drivers (I use the proprietary ones on a laptop) and webkitgtk.
This issue may be related: #32580
