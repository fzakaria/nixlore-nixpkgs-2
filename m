From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Coredump wayland nvidia
Date: Wed, 23 Nov 2022 17:14:21 +0000
Message-ID: <202560.c1325409511@nixpkgs.nixlore.dev>
In-Reply-To: <202560@nixpkgs.nixlore.dev>
References: <202560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202560#issuecomment-1325409511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's a recent regression for you, perhaps using the xwayland variant helps you?  I believe you can try by running `MOZ_ENABLE_WAYLAND=0 firefox`
