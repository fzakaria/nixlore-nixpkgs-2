From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Sun, 30 Apr 2023 19:15:55 +0000
Message-ID: <219156.c1529119203@nixpkgs.nixlore.dev>
In-Reply-To: <219156@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#issuecomment-1529119203
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've currently set this branch as a flake input as well and hope I'll be able to test this one a little over the coming days (though I'm not sure how much time I will have).

One thing I immediately noticed is that on GNOME Wayland I was unable to start any game or jump into the BIOS, as that results in `The Wayland connection experienced a fatal error: Protocol error`. Setting `QT_QPA_PLATFORM=xcb` resolves the issue.

I assume this is an upstream issue, but perhaps there is something we can do as a workaround in the package?
