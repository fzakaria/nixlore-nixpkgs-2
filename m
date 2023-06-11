From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sun, 11 Jun 2023 12:22:00 +0000
Message-ID: <237183.c1586143806@nixpkgs.nixlore.dev>
In-Reply-To: <237183@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#issuecomment-1586143806
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unsure how do I add a desktop icon for this package. I'm using KDE Plasma and do not see this package on my app menu. I have referred to [this thread](https://discourse.nixos.org/t/create-a-desktop-file-from-script/5126) to no avail.

makeDesktopItem + copyDesktopItems

there are many examples over nixpkgs
