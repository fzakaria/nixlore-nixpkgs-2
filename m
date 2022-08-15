From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Mon, 15 Aug 2022 05:49:13 +0000
Message-ID: <186604.c1214642887@nixpkgs.nixlore.dev>
In-Reply-To: <186604@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#issuecomment-1214642887
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the udev rules a separate package? Why not install them in the existing libsigrok package?

I thought is was common practice to separate udev rules from the normal package, but I checked it now and there are many counter examples with udev rules as part of the normal package. So I moved them into the libsigrok package as suggested.
