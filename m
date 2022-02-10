From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: fix wrongly shown version number and remove manual packaging (closes #157005)
Date: Thu, 10 Feb 2022 16:10:51 +0000
Message-ID: <157147.c1035106321@nixpkgs.nixlore.dev>
In-Reply-To: <157147@nixpkgs.nixlore.dev>
References: <157147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157147#issuecomment-1035106321
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be inclined to merge this now, would you please mark the PR as ready?

I haven't had the time to test it, since I don't use this extension. When I skimmed the extension I just noticed that the build number is being set when released and I didn't see anything that could cause issues. Also those seem to be build dependencies.
https://github.com/NixOS/nixpkgs/blob/a6e45b089318e833f5371fb57d662eb79e3ef770/pkgs/desktops/gnome/extensions/dash-to-panel/default.nix#L14-L16
