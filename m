From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwacom: 2.6.0 -> 2.7.0
Date: Tue, 06 Jun 2023 12:57:31 +0000
Message-ID: <232711.r1465143512@nixpkgs.nixlore.dev>
In-Reply-To: <232711@nixpkgs.nixlore.dev>
References: <232711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232711#pullrequestreview-1465143512
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

libwacom only holds tablet descriptions for different tablets to be properly recognized in f.x. GNOME and does not add new features to the wacom driver (outside of new tablet descriptions). So this should be a simple merge outside of the large percentage of affected packages. 

Recommended to backport to 23.05 as it safely adds support for more tablet devices, such as Lenovo Yoga 7 and HP x360 laptops.

Reviewed-by: soupglasses <soupglasses@users.noreply.github.com>
