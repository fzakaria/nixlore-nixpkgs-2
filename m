From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Thu, 26 May 2022 06:37:48 +0000
Message-ID: <158310.c1138210360@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1138210360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No other platforms use that files, but the license change affect other platforms.

That is why [I wrote](https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1138140403):

> One possibility would be to set the default value of `unfreeIncludeHDCPBlob` to `false` on all platforms except rk3399, since doing so on those platforms would not produce any change in the resulting output.

The current `unfreeIncludeHDCPBlob` approach wasn't my idea; it was requested [here](https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1032002903).  This was my first PR submitted to nixpkgs so I went along with what the reviewer asked me to do.
