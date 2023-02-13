From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with WLR_RENDERER=vulkan on Nvidia
Date: Mon, 13 Feb 2023 20:36:21 +0000
Message-ID: <216002.c1428646025@nixpkgs.nixlore.dev>
In-Reply-To: <216002@nixpkgs.nixlore.dev>
References: <216002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216002#issuecomment-1428646025
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a wlroots specific [issue](https://gitlab.freedesktop.org/wlroots/wlroots/-/issues/3283), it has already been [fixed upstream](https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/3850), but the latest version doesn't contain the fix yet.
