From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Fri, 13 Oct 2023 14:41:30 +0000
Message-ID: <258328.c1761636189@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1761636189
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura We need to remove the warning from the aliases, unfortunately, they're causing all invocations of `nix search` to issue warnings.

I apologize for misguiding you, I should've known this would happen.

Let's just leave them as normal aliases, and convert to a throw after the release.
