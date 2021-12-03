From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Fri, 03 Dec 2021 17:21:46 +0000
Message-ID: <146795.c985694638@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-985694638
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I can get the service to work in chroot, but I have no way of getting tetrd.socket so the userspace app can see it.
Is there any way of getting /run/tetrd/run/tetrd.sock to, well, exist?
Seems to be a chroot systemd thing.
