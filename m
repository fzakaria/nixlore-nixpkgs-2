From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Fri, 08 Jul 2022 15:54:00 +0000
Message-ID: <175297.c1179141091@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1179141091
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pico-sdk` could have a input parameter e.g. (`tinyusbSupport`). Then we have 2 packages in all-packages. I guess we can exclude the one with `tinyusb` from being build on Hydra?
What do you think?
