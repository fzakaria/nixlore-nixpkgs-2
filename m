From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Thu, 04 Jun 2020 07:47:53 +0000
Message-ID: <89123.c638671469@nixpkgs.nixlore.dev>
In-Reply-To: <89123@nixpkgs.nixlore.dev>
References: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123#issuecomment-638671469
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. This is unfortunate as it means that the whole system must be restarted in order to apply security updates. Also, this link seems to be about applications not handling dbus restarts correctly, not about dbus blocking for a few seconds when restarting, but I guess it doesn't change much.

Closing the issue as it looks like we can't do much about this.
