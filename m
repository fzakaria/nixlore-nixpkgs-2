From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: screenshots are darker when selecting the area
Date: Sat, 24 Oct 2020 15:45:07 +0000
Message-ID: <100434.c715946806@nixpkgs.nixlore.dev>
In-Reply-To: <100434@nixpkgs.nixlore.dev>
References: <100434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100434#issuecomment-715946806
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never had this issue. This has to do with the screenshot window timeouts, see these issues https://github.com/elementary/screenshot/issues/50 https://github.com/elementary/gala/issues/211. In the issue for gala someone was actually able to reproduce it recently https://github.com/elementary/gala/issues/211#issuecomment-705239902.
The issue here is, pantheon's development is steered to their upcoming release. So gala master and screenshot master are way ahead. So we'd have to try to reproduce on those, but currently gala master doesn't build https://github.com/elementary/gala/issues/915. I intend to fix that issue but I have too much to do sometimes.
