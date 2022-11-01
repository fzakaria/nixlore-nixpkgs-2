From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedv: 1.8.3.1 -> 1.8.4
Date: Tue, 01 Nov 2022 10:03:05 +0000
Message-ID: <198852.c1298296971@nixpkgs.nixlore.dev>
In-Reply-To: <198852@nixpkgs.nixlore.dev>
References: <198852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198852#issuecomment-1298296971
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.

I suggest that @markuskowa should have a quick glance at the changes to the `codec2` derivation. Now that the circular dependency has been resolved, it may or may not make sense to just enable LPCNet support (`-LPCNET:BOOL=ON`) unconditionally.
