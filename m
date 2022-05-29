From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Sun, 29 May 2022 18:09:54 +0000
Message-ID: <175297.c1140498424@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1140498424
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting!

TinyUSB submodule is rather huge. When I enable `fetchSubmodules`, closure size rises to 1,6 GiB. Main reason to package `pico-sdk` is `picotool`. Could you fetch submodules locally instead?
