From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Pantheon updates 2021-10-25, 2021-10-26
Date: Tue, 26 Oct 2021 14:26:52 +0000
Message-ID: <142810.c951997093@nixpkgs.nixlore.dev>
In-Reply-To: <142810@nixpkgs.nixlore.dev>
References: <142810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142810#issuecomment-951997093
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more testing, I came up a conclusion that wingpanel did not *disappear* from the pantheon greeter, it just loads much slower now, after waking up the machine, I need to wait at most 20-30 seconds for wingpanel to appear on my greeter. So if reverting elementary/granite#529 *resolves the issue*, I guess it just means reading something from the portal does take some time (sorry I am not familiar with portals and not sure if this is really related and these are just my guessings)...
