From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fails to build on nixpkgs master
Date: Sat, 10 Apr 2021 10:14:47 +0000
Message-ID: <118931.c817112571@nixpkgs.nixlore.dev>
In-Reply-To: <118931@nixpkgs.nixlore.dev>
References: <118931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118931#issuecomment-817112571
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #119003 to hopefully fix the build. I've also looked into overriding libva but that turned out to be pretty complex/dirty and likely cannot safe us from a Chromium rebuild so the patch is probably the better option.
