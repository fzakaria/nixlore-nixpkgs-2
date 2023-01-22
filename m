From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 13:36:12 +0000
Message-ID: <210205.c1399490082@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399490082
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's too much personal preference and hardware-dependence involved here for this to satisfy everyone. The initial goal of this PR was to improve on the defaults, especially considering the current setup is unreliable.

My 14", 1080p laptop looks good enough to me without any scaling, while my 32", 4k desktop monitor is hard to use without despite similar pixel densities (viewing distance matters, and that thing is way too big).

I believe this was originally introduced for very high DPI laptops where the default font is comically small. In that case, it's going to look similar to a 1080p display.

Like I said above, there's only so much that can be done for the kernel console. It would be great if userspace consoles were a reasonable option. I personally settled on running tuigreet in foot with a bare-minimum sway config to have sensible text rendering (couldn't get kmscon to work for some reason).
