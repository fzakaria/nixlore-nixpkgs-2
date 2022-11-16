From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: alpha28 -> alpha34
Date: Wed, 16 Nov 2022 11:04:47 +0000
Message-ID: <181097.r1182359771@nixpkgs.nixlore.dev>
In-Reply-To: <181097@nixpkgs.nixlore.dev>
References: <181097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181097#pullrequestreview-1182359771
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fails to build.

It needs `NO_STEAMWORKS=true` added to `makeFlags` to disable the `steamworks` integration.

Also, the pr title should be `alpha34` not `alpha35`.
