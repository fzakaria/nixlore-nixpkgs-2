From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT apps ignoring `QT_QPA_PLATFORM=wayland`
Date: Wed, 28 Sep 2022 20:10:17 +0000
Message-ID: <193381.c1261414251@nixpkgs.nixlore.dev>
In-Reply-To: <193381@nixpkgs.nixlore.dev>
References: <193381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193381#issuecomment-1261414251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the attributes for the packages you are using? I cannot find peazip. How did you install them?

`qtcreator` and `wireshark` start just fine for me, running them from terminal without installing them but I am running X session. But the error sounds more like inconsistent libraries (e.g. when using apps from a different channel, or when you `nixos-rebuild switch` but the environment still contains old variables). Maybe try logging out and logging in again.
