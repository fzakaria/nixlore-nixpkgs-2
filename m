From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails to restart on i686
Date: Sun, 07 Feb 2021 12:28:12 +0000
Message-ID: <110736.c774666416@nixpkgs.nixlore.dev>
In-Reply-To: <110736@nixpkgs.nixlore.dev>
References: <110736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110736#issuecomment-774666416
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem is you haven't specified either `wireless.userControlled.enable = true`

The user experiencing this problem reported that this fixed it, thanks.
