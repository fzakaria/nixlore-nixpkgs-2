From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 31 Jan 2023 10:57:49 +0000
Message-ID: <205954.c1410151451@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1410151451
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, yes I have been using insync myself using this PR, happy to push to merge if more people tested it.

And yes, a known issue is that the insync tray icon doesn't show image correctly. I have fought this issue with  @lilyinstarlight for a few hours, and the conclusion was: it's very likely due to insync packaging decided to sanitizing the input required XDG_ environment variable and causing not reading icons correctly on Nix.

If you all okay with this known bug before we can find a new workaround, I will push to the right force to help us merge this!
