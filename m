From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 22 Dec 2022 19:17:38 +0000
Message-ID: <207135.c1363260245@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1363260245
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that a basic desktop system with Xfce and Firefox builds, boots, and seems to work okay.

One comment is that I would prefer this be one commit instead of two, with the message clarifying that the bootstrap tools in the commit are generated after the commit's other changes. This would avoid a unique and broken environment during e.g. bisection.
