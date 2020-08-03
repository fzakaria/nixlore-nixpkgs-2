From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Mon, 03 Aug 2020 20:04:05 +0000
Message-ID: <94254.c668215607@nixpkgs.nixlore.dev>
In-Reply-To: <94254@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#issuecomment-668215607
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee 

> @LouisDK1 Sorry, I can't help with that. In general packages should be able to access the network without you having to do anything special. I suspect you will have to try to use strace and/or wireshark to figure out what's going on.

Turns out it has a firewall related issue. I have suggested adding a comment in another pull req for libhdhomerun.

I've made some changes. "vlc" has to be installed for the application to playback streams hence added. 
I've also included both gcc and gnumake at the top. If that unnecessary just let me know - they're needed at build time.
