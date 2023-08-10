From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 19:05:16 +0000
Message-ID: <248278.c1673757212@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673757212
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I presume we have an informative added error context when we access the type? Or it might just print the location of the `types.string`?

The `throw` does not seem to give anything useful, at least :( Not sure if the warning will be different.
