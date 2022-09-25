From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Sun, 25 Sep 2022 00:31:59 +0000
Message-ID: <192781.c1257090609@nixpkgs.nixlore.dev>
In-Reply-To: <192781@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#issuecomment-1257090609
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is because sandboxing is on by default on Linux but not on MacOS. I think this can sometimes break the hermeticity of builds and still allow network access during the build phase. It is also somewhat mysterious to me, though. Maybe @jonringer or @FRidh would have more insights.
