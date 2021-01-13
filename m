From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.2.0 -> 2.3.0
Date: Wed, 13 Jan 2021 15:30:38 +0000
Message-ID: <107187.c759524365@nixpkgs.nixlore.dev>
In-Reply-To: <107187@nixpkgs.nixlore.dev>
References: <107187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107187#issuecomment-759524365
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to get this working myself (I really wanted to try the monotonic infill) and these are much the same changes I made. I did also end up adding `hicolor-icon-theme` because it was complaining about it being missing in the logs, but I'm not sure if it being missing actually affects anything.

I have `hicolor-icon-theme` in my home-managers packages, so I didn't see that. I've added it to our inputs though as at least some packages do add it to their inputs. Not sure if this correct though...
