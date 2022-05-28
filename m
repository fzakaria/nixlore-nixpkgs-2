From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring 1.10.3 fails to launch with ozone-platform=Wayland
Date: Sat, 28 May 2022 15:52:40 +0000
Message-ID: <175069.c1140287669@nixpkgs.nixlore.dev>
In-Reply-To: <175069@nixpkgs.nixlore.dev>
References: <175069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175069#issuecomment-1140287669
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be multiple packaging issues (https://github.com/NixOS/nixpkgs/issues/158175). It might help to look at Google Chrome (especially recent-ish changes: https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/browsers/google-chrome). It might e.g. require cleaning up some symlinks (https://github.com/NixOS/nixpkgs/commit/c3e8270c3a623c8230879d8eb174d31fb9382d35). I also "fixed" it via https://github.com/NixOS/nixpkgs/pull/155138/files once but IIRC that's the wrong approach. But I'm a bit out of the loop as I don't use Electron anymore.
