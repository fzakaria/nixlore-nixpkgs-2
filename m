From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Tue, 28 Dec 2021 18:43:48 +0000
Message-ID: <150398.c1002235546@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-1002235546
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not experienced at debugging this kind of thing but happy to give it a shot if there are any hints for where to get started. :)

If you have time it would be nice if you or someone else could use strace (or similar tools) to figure out where Chrome/Chromium is looking for `libvulkan.so.1`. Something like `strace -fe file google-chrome-beta ...` (see `man strace` - e.g. `-o filename` can be useful as well). It's a bit advanced though. I'm hoping that I can also give it a go soon (currently working on a few other Chromium TODOs).
