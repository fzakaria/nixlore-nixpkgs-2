From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma hard-kills Brave browser on session end
Date: Wed, 20 Oct 2021 10:23:24 +0000
Message-ID: <142263.c947532460@nixpkgs.nixlore.dev>
In-Reply-To: <142263@nixpkgs.nixlore.dev>
References: <142263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142263#issuecomment-947532460
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mention it because I didn't try it :) 

Not sure what happened but I did a couple of tests now with Chromium and both Brave and Chromium shut down gracefully on logout but both crashes on shutdown/reboot.

Funnily enough Chromium only crashed after I opened 5+ tabs, with just two opened, it "survived" the reboot correctly so I guess there might be some kind of time out issue.
