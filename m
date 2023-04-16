From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 12:07:46 +0000
Message-ID: <226346.c1510355440@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510355440
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ybnesm could be that this is another problem with `DeviceAllow`. if removing that doesn't fix the problem we'll probably have to drop DynamicUser and run as a fixed user with sufficient group permissions (or root, if all else fails)


No, it doesn't work without `DeviceAllow` either. Can we just run as root without too much effort like [here](https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1474853757). This will not damage the system and will be a little easier to maintain.
