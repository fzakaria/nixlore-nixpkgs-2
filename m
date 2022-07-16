From: "SDAChess" <SDAChess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criterion: 2.3.3 -> 2.4.1, used prebuilt packge
Date: Sat, 16 Jul 2022 21:57:10 +0000
Message-ID: <181765.c1186303210@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765#issuecomment-1186303210
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a pretty poor fix. Have you considered adding a patch to the build files instead? Binary releases can lead to many more issues than they fix.

I've looked into a fix already but the new build system that they are using (meson) makes building from the source really hard without having to download external dependencies during the build process, which is explicitly disabled in the packaging code for Meson. I couldn't fix it myself but maybe you could give it a try?
