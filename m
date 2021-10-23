From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Indigenous-desktop : an IndieWeb sites reader
Date: Sat, 23 Oct 2021 22:42:20 +0000
Message-ID: <133505.c950227576@nixpkgs.nixlore.dev>
In-Reply-To: <133505@nixpkgs.nixlore.dev>
References: <133505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133505#issuecomment-950227576
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one has been quite a struggle:
- If you build from source, it requires downloading something from Github on the build process, which goes against the way Nix builds stuff.
- If you build it from the zipfile, as it is an Electron application, it should be easy. The problem is that they are not offering the `app.asar` content on it. I could try to patch it, but I'm pretty sure it might not work as intended.

EDIT: Yes, just built it through patching and it definitely does not work. What I would recommend here is asking the developer to provide the `app.asar` on the zipfile, so it gets easier to link Electron with the application.
