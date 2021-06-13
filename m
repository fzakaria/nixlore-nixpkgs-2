From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Sun, 13 Jun 2021 21:31:39 +0000
Message-ID: <109133.c860272966@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-860272966
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with changing the default behavior, but not with breaking people's setups. In other words, if this change means future users need to take an extra step to enable DRM, that's okay IMO. If, on the other hand, it meant people currently using FF with DRM (myself) have to go do something to get it to work, I'm less receptive to it.

From the discussion here, it seems to be the former, as it only changes some default configs, which is perfectly fine with me.

Before merging, ideally, someone would test:
- [ ] If you had DRM enabled / working, does it still work?
- [ ] Can you enable / use DRM after this change without having to recompile FF?

Finally, we have to be careful changing FF defaults because of the copyright issues. If we stray from what Mozilla deems acceptable defaults we have to disable all the FF branding and so on. I have no idea how to check this though. In the past, for Thunderbird, I just asked on MozIRC until I got someone to say it was alright. That IRC is gone now, but maybe Matrix might be the place to ask?
