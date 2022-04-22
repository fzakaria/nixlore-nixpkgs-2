From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use pathlib.Path over os.path
Date: Fri, 22 Apr 2022 09:24:58 +0000
Message-ID: <146716.c1106236447@nixpkgs.nixlore.dev>
In-Reply-To: <146716@nixpkgs.nixlore.dev>
References: <146716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146716#issuecomment-1106236447
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the extra type safety is a good thing and it should be very easy to fix for any downstream user that uses it, right? I mean, are there any situations where it would be hard to get away from string arguments?
