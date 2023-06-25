From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: implement systemd.network-wait-online.ignore option
Date: Sun, 25 Jun 2023 10:13:19 +0000
Message-ID: <238939.c1606009080@nixpkgs.nixlore.dev>
In-Reply-To: <238939@nixpkgs.nixlore.dev>
References: <238939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238939#issuecomment-1606009080
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> Just in case you don't know already, `systemd.network.wait-online.anyInterface = true;` may also fix your issue.

Or maybe [`systemd.network.wait-online.ignoredInterfaces`](https://github.com/NixOS/nixpkgs/blob/3ae20aa58a6c0d1ca95c9b11f59a2d12eebc511f/nixos/modules/system/boot/networkd.nix#L3030) might? 🙃

Sorry for wasting your time on this review. This has been sitting in my outbox queue so long that apparently we already grew that option.
