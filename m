From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: resolve mdns over only over ipv4
Date: Tue, 31 Oct 2023 11:40:15 +0000
Message-ID: <258424.c1787048884@nixpkgs.nixlore.dev>
In-Reply-To: <258424@nixpkgs.nixlore.dev>
References: <258424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258424#issuecomment-1787048884
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make mDNS useful for IPv6 and especially lladdrs, someone has to go there and send a patch to glibc and musl to close https://sourceware.org/bugzilla/show_bug.cgi?id=14413.
