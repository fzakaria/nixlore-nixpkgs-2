From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Mon, 17 May 2021 09:17:48 +0000
Message-ID: <107728.r660739155@nixpkgs.nixlore.dev>
In-Reply-To: <107728@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#pullrequestreview-660739155
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

The change is backward compatible.

~~There are one more possible option for swap devices in fstab (at least on my current system) : `nofail`. That could be added later if it's needed. They are not too many options so listing them explicitly (rather than using something like `extraOptions`) is fine.~~
