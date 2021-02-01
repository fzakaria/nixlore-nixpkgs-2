From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix show-ip command to support IPv6 addresses
Date: Mon, 01 Feb 2021 10:05:21 +0000
Message-ID: <111530.c770735943@nixpkgs.nixlore.dev>
In-Reply-To: <111530@nixpkgs.nixlore.dev>
References: <111530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111530#issuecomment-770735943
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, any reason you're not using `hostAddress6` and `localAddress6`?

In that case you could look for `LOCAL_ADDRESS` and `LOCAL_ADDRESS6` in `nixos-container.pl`.
