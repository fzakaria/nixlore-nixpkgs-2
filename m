From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Sun, 14 Nov 2021 19:53:37 +0000
Message-ID: <144010.c968353060@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-968353060
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question about supporting MacOS. I'm building on NixOS and don't have access to a MacOS device.
From the NFD installation guide the build needs Xcode to be installed. How can I make sure it is in nix? I couldn't find an xcode derivation.

We don't have xcode for packaging purposes, I think because it's unfree so we couldn't use it on hydra. We do have a fake xcbuild package which provides some subset of functionality and is sometimes sufficient for packaging purposes.

I wouldn't worry about mac os if you don't have a machine to test on. Enterprising darwin users are free to make the necessary changes if they want to use it.
