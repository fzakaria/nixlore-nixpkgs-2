From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Tue, 19 Apr 2022 22:01:25 +0000
Message-ID: <167526.c1103212277@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1103212277
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/169365 for a quick and dirty fix - the code isn't pretty but should do the job (I wish `fetchpatch` would support Base64 patches or even better: Gerrit and gitiles would support fetching patches using a sane format like basically any other web VCS frontend does...). Anyway, I'll check if the VM test passes (although that patch is so trivial that it should be unnecessary) and can merge the fix tomorrow.
