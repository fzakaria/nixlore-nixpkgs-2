From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 12:15:05 +0000
Message-ID: <169296.c1133882983@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133882983
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought the workground posted above can be added into the qtwrapper.

Having a `qt.conf` inside the bin output of every qt application means a lot of conflicts when trying to install them into a profile, thus not a viable solution.
