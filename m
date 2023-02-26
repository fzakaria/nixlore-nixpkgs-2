From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: add vulkan-loader to library path
Date: Sun, 26 Feb 2023 13:32:23 +0000
Message-ID: <218410.c1445363122@nixpkgs.nixlore.dev>
In-Reply-To: <218410@nixpkgs.nixlore.dev>
References: <218410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218410#issuecomment-1445363122
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems similar to the existing patch to add `libEGL` support in the `preFixup` hook. Perhaps this could be added to that instead of creating a wrapper.
