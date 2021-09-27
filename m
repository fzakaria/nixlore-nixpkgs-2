From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Mon, 27 Sep 2021 15:30:07 +0000
Message-ID: <138844.c927986807@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-927986807
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If 9pfs is really the bottleneck increasing the `msize` should improve the performance a bit.
This [page](https://wiki.qemu.org/Documentation/9psetup#Performance_Considerations_.28msize.29) suggests values as high as 100MiB. I haven't tried such large values, yet.
