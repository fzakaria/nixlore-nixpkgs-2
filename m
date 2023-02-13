From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Mon, 13 Feb 2023 13:13:36 +0000
Message-ID: <215316.c1427923404@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1427923404
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does the `darwin.apple_sdk_11_0` in `all-packages.nix` do and is that really necessary? I'd assume/hope the `inherit` is enough.

The inputs are sorted… somehow? I just added `gtkmm3` there, because that's where the other gtk stuff is.

Edit: apparently `darwin.apple_sdk_11_0.callPackage` uses a newer sdk on darwin and is a noop otherwise?
