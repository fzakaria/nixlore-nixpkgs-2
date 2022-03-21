From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 21 Mar 2022 06:14:08 +0000
Message-ID: <152113.c1073516404@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1073516404
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm digging into the "no sound" issue on my machine. strace seems to show a lot of ongoing activity around ALSA. Excerpt: https://gist.github.com/lukego/5aa1225999600641e1c9a091fe0ce93e. I don't see Resolve listed in `pavucontrol`. I'm starting to learn about how to troubleshoot ALSA client problems with pipewire...
