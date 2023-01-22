From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 13:23:40 +0000
Message-ID: <210205.c1399483179@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399483179
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The kernel only uses the framebuffer resolution and font dimensions to decide, so a 1080p display will default to the 8x16 font regardless of its physical size.

That's unfortunate. Then I'd :-1: on this solution, because my HiDPI laptop is 1920x1080, while my not-so-HiDPI desktop monitor is 2560x1440. This "automatic behavior" will do exactly the inverse of what I want.
