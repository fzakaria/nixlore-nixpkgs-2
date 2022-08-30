From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube-yt-dlp: 2.3.367 -> 2.4.093
Date: Tue, 30 Aug 2022 09:24:59 +0000
Message-ID: <187488.c1231404141@nixpkgs.nixlore.dev>
In-Reply-To: <187488@nixpkgs.nixlore.dev>
References: <187488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187488#issuecomment-1231404141
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This line could need a comment explaining what it does
> 
> ```
> sed -i "/^\s*'pgi',$/d" setup.py
> ```

It deleted [this dependency](https://github.com/axcore/tartube/blob/v2.4.093/setup.py#L217), which is now commented out, so it's not needed anymore.
