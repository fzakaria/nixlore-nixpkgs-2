From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Sat, 22 Oct 2022 09:16:11 +0000
Message-ID: <197150.r1151902210@nixpkgs.nixlore.dev>
In-Reply-To: <197150@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#pullrequestreview-1151902210
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to be mostly working fine, except some of the icons are missing (e.g. in settings)
![image](https://user-images.githubusercontent.com/34243578/197331507-7392d198-8089-42f3-a2e8-bed4ce895782.png)

Additionally, I agree that given prismlauncher targets qt6 it should probably be the default, although there should likely be some more consideration as qt6 doesn't yet have theming options in NixOS modules or in home-manager
