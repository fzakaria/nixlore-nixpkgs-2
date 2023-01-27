From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireless: fix failure on missing config file
Date: Fri, 27 Jan 2023 13:41:21 +0000
Message-ID: <212685.c1406525297@nixpkgs.nixlore.dev>
In-Reply-To: <212685@nixpkgs.nixlore.dev>
References: <212685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212685#issuecomment-1406525297
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this change benefits connman, it's not limited to the use with connman.

It pretty much is: without a configuration file you can only control wpa_supplicant from dbus, so essentially only connman and maybe NetworkManager. I could just test that the daemon is running without connman.
