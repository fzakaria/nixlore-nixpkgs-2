From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: enable audio redirection
Date: Wed, 15 Dec 2021 19:19:35 +0000
Message-ID: <147193.c995113487@nixpkgs.nixlore.dev>
In-Reply-To: <147193@nixpkgs.nixlore.dev>
References: <147193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147193#issuecomment-995113487
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking at how to enable my microphone to connect to my remote desktop myself on weekends, wondering if there's some kind of config change I needed to do on my own machine or if this was something that required revision in nixpkgs.

I got to page 9 of https://www.vmware.com/pdf/horizon-view/horizon-view-client-linux-document.pdf where I see that certain .so files are required as well as Video4Linux2 and libv4l - and I'm not entirely sure how to detect if those libs are there or not. I decided to open a ticket but it looks like this is attempting to get there, so I'm looking for the next issue on this. Thank you buckley310 for your contributions here.

(or see here: 
https://docs.vmware.com/en/VMware-Horizon-Client-for-Linux/2111/horizon-client-linux-installation/GUID-0F38262E-9265-4273-9641-206FAF401CA4.html )
