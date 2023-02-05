From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Sun, 05 Feb 2023 01:32:14 +0000
Message-ID: <213978.c1416895343@nixpkgs.nixlore.dev>
In-Reply-To: <213978@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#issuecomment-1416895343
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still leaks reference to Go through `bin/kitten`. Using `removeReferencesTo` could be a short term solution I suppose.
