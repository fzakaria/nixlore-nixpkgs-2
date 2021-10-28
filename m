From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Indigenous-desktop : an IndieWeb sites reader
Date: Thu, 28 Oct 2021 16:31:14 +0000
Message-ID: <133505.c954009588@nixpkgs.nixlore.dev>
In-Reply-To: <133505@nixpkgs.nixlore.dev>
References: <133505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133505#issuecomment-954009588
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL the `resources/app` directory can be used as a flag for the wrapper. Discovered this because I tried to pack it into an `app.asar` and got a bunch of errors when running the application, pointing to the `resources/app` directory content.

Got it working with Electron 9, so you might need to enable the insecure flag to install it.
