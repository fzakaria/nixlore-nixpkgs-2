From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 15 Nov 2020 13:32:42 +0000
Message-ID: <102235.c727570442@nixpkgs.nixlore.dev>
In-Reply-To: <102235@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#issuecomment-727570442
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed usage of wrapGappsHook. paperwork was crashing when opening a gtk file chooser, but I had not caught that when running paperwork in xfce-terminal because then paperwork was indirectly wrapped by xfce-terminal's own wrapper.
