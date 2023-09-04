From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotdoc: 0.13.7 -> 0.15
Date: Mon, 04 Sep 2023 13:01:18 +0000
Message-ID: <252196.c1705235557@nixpkgs.nixlore.dev>
In-Reply-To: <252196@nixpkgs.nixlore.dev>
References: <252196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252196#issuecomment-1705235557
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there anything else that needs checking?
> 
> I'm still away from my computer for Dragon Con, but I intended to get to this tonight. If the gstreamer suite (including plugin sets) all builds fine, the diff looks good with me

Ah, I didn't realize, have fun!

Triggering the gstreamer tests again since gst_all_1.gstreamer on x86_64-darwin failed with what looks like unrelated errors:

@ofborg build gst_all_1.gstreamer
