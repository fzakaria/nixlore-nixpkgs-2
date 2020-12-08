From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring a 16 character long bridge interface name is accepted but the generated systemd netdev unit fails
Date: Tue, 08 Dec 2020 14:39:54 +0000
Message-ID: <101273.c740659127@nixpkgs.nixlore.dev>
In-Reply-To: <101273@nixpkgs.nixlore.dev>
References: <101273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101273#issuecomment-740659127
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd/blob/master/NEWS#L1496-L1506 might be related. udev now supports longer AlternativeNames
