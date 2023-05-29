From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 29 May 2023 08:26:46 +0000
Message-ID: <222536.c1566753010@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1566753010
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests are now ready. 3 SSIDs are created with different authentication schemes, but currently only wpa3-sae is tested. I don't see a way to tell `networking.wireless` that we want to connect to 3 networks simultaneously using 3 different interfaces. We could theoretically run 3 machines instead, but I'm not sure if that's desirable. Please add your thoughts :)

I see multiple things:

- having 3 nodes connecting simulatenously to an AP is not shocking to me
- having 3 test variants doing the same test but connecting to one of each network
- driving networkmanager/something to connect to the 3 nets using 3 different interfaces on the same node

You can pick one depending what is the rationale for the system under test, I don't know that much hostapd to decide for a sensible one.
