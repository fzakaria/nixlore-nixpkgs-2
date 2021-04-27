From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.25 -> 0.3.26
Date: Tue, 27 Apr 2021 15:23:37 +0000
Message-ID: <120833.c827696032@nixpkgs.nixlore.dev>
In-Reply-To: <120833@nixpkgs.nixlore.dev>
References: <120833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120833#issuecomment-827696032
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has renamed config keys that are present in the default config files and will likely do that again in the future. This would make an old unmodified default config no longer work the intended way so it's something I'd like to detect. Users' customized configs are their own problem and the tests aren't concerned with those.
