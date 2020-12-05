From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabba: easy access to various JDK versions
Date: Sat, 05 Dec 2020 11:26:23 +0000
Message-ID: <105924.c739238294@nixpkgs.nixlore.dev>
In-Reply-To: <105924@nixpkgs.nixlore.dev>
References: <105924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105924#issuecomment-739238294
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't run GUI applications: https://github.com/taku0/JavaSample/blob/master/JavaSample.java

Thanks! I added patchelf invocations to correctly link the X11 libraries - now the example starts, but doesn't work correctly yet (something around finding fonts)
