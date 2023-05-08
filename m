From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 08 May 2023 17:24:36 +0000
Message-ID: <222536.c1538757597@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1538757597
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR seems very promising and desirable. @oddlama, is there anything I can do to help with this PR?

This PR is 95% finished, the main part that is still missing is the bssid calculation logic. That is where we should probably do something similar to what OpenWrt does, but last time I looked at it seemed non-trivial. Once that is sorted out this should be ready to go. Apart from that, general feedback and code review is always welcome.

There might also be some other things that we could learn from OpenWrt, especially regarding options for WiFi 6+6E - although this might be better suited as a separate PR after this one is done. If you want to discuss details, I'm always available on the NixOS matrix space.

And more testing of course :)
