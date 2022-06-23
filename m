From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Thu, 23 Jun 2022 20:53:17 +0000
Message-ID: <177273.c1164863060@nixpkgs.nixlore.dev>
In-Reply-To: <177273@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1164863060
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi We don't seem to have any testing infrastructure for `nixos/lib` So I've only added tests for the new string functions (and only positive ones at that)

I feel like the `escapeSystemdPath` is complicated enough to warrant some testing but I'm not sure if this PR is the right place to add tests to `nixos/lib`
