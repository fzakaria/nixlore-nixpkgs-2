From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia udev process fails
Date: Wed, 06 Jul 2022 07:44:10 +0000
Message-ID: <165719.c1175893672@nixpkgs.nixlore.dev>
In-Reply-To: <165719@nixpkgs.nixlore.dev>
References: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719#issuecomment-1175893672
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after some testing, I found that #126604 resolves the udev errors in the log. It didn't fully resolve my HDMI issues, but it did help. I was able to render retroarch to an external monitor via VK_KHR_display, which I wasn't able to do previously. So that's definitely an improvement, and the system stalling repetitive erros are also gone. The PR does have a merge conflict but it's pretty simple to resolve, I just copy and pasted the line from the PR replacing the existing line in a fork of nixos-unstable to test and it worked well.
