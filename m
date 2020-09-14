From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nm-applet: starts the applet with Appindicator support
Date: Mon, 14 Sep 2020 23:06:37 +0000
Message-ID: <98004.c692364738@nixpkgs.nixlore.dev>
In-Reply-To: <98004@nixpkgs.nixlore.dev>
References: <98004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98004#issuecomment-692364738
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Pantheon and `nm-applet`, it is not clear to me that Pantheon is making any use of `nm-applet`, although it is started in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/pantheon.nix#L242.

The network indicator in Pantheon pane looks different from `nm-applet`, and it does not go away and still works after killing `nm-applet`.

Would it be possible that Pantheon has its own network indicator and do not use `nm-applet`?

![Screenshot from 2020-09-14 19 51 39](https://user-images.githubusercontent.com/1217934/93146222-9b6f3180-f6c4-11ea-8d3c-e383c033b393.png)
