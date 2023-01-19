From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Thu, 19 Jan 2023 23:14:57 +0000
Message-ID: <209844.c1397731635@nixpkgs.nixlore.dev>
In-Reply-To: <209844@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#issuecomment-1397731635
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this might be a different problem than the one I fixed in this PR:
> 
> `[2904161:0115/203658.856659:FATAL:gpu_data_manager_impl_private.cc(448)] GPU process isn't usable. Goodbye.`
> 
> Does it display anything at all? Does `gitkraken --disable-gpu` work?

`--disable-gpu` fixes this issue. Thank you for the help.
