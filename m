From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Fri, 04 Mar 2022 00:28:06 +0000
Message-ID: <161366.c1058697295@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1058697295
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how "fixable" `rustc.x86_64-darwin` would be, it only seems to broken because we're trying to do an emulated build ...

As the hardware situation is temporary, can we do a native build manually and upload it to the cache?
