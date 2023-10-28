From: "AE1020" <AE1020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --vmsvga fails
Date: Sat, 28 Oct 2023 02:50:58 +0000
Message-ID: <147971.c1783674660@nixpkgs.nixlore.dev>
In-Reply-To: <147971@nixpkgs.nixlore.dev>
References: <147971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147971#issuecomment-1783674660
X-GitHub-Login: AE1020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [#243671](https://github.com/NixOS/nixpkgs/issues/243671) which seems to delve into the source of the problem more deeply... should this be marked a duplicate of that?

> `services.xserver.displayManager.gdm.enable = false` also fix it for me

This caused my display to just be black when I rebooted.  :-(
