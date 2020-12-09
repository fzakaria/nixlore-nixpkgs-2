From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Wed, 09 Dec 2020 21:30:51 +0000
Message-ID: <104810.c742075486@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-742075486
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed changes which fix the `kf.windowsystem` error. This stops windows hiding behind the panel when maximized. It does not have any effect on the missing panel configuration.

I also noticed that `plasma-nm` or `kwallet` is broken; I can't sign in to my wireless network. I haven't investigated much, though.
