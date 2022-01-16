From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sun, 16 Jan 2022 13:13:06 +0000
Message-ID: <147557.c1013873905@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1013873905
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16/01/22 14:08, Florian Franzen ***@***.***> wrote:
> I think this is a bit premature and I would at least wait till the
> |--ozone-platform-hint|
> <https://chromium-review.googlesource.com/c/chromium/src/+/3188974> is a
> bit more generally available across chromium based apps.
This PR still require the individual packages to be modified to add support, so that we can add it to each of them individually after checking they support it
