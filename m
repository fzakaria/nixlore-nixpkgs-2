From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdlauncher: init at 1.1.30
Date: Wed, 19 Jul 2023 00:52:04 +0000
Message-ID: <244249.c1641211214@nixpkgs.nixlore.dev>
In-Reply-To: <244249@nixpkgs.nixlore.dev>
References: <244249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244249#issuecomment-1641211214
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have currently. I thought I had it finished but I only just realized that it wasn't actually building gdlauncher, just doing more dependency stuff, which is why the desktop file never actually worked. Changing anything before the installPhase will cause it to not build. 

I've looked at other buildNpmPackage projects and I see some use a makeWrapper for electron so i tried the same thing but it doesn't work in this case.

I'm putting this here so others can offer suggestions.

Note: I have a different PR with my commit to add me to maintainers so I'll keep that out of here unless needed.
