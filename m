From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Thu, 19 Jan 2023 17:07:58 +0000
Message-ID: <211603.c1397318863@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1397318863
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the fish package gets overridden by a user, that mechanism would fail

assuming that the same check were used those two variants would fail in the same circumstances. maybe a little overhaul of the shell assignment could help with both, allowing either a path to be set or the name of a supported shell (which would then be activated automatically). :thinking: but that's definitely not for this pr, just an idea.
