From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Thu, 09 Feb 2023 14:38:32 +0000
Message-ID: <215116.c1424293404@nixpkgs.nixlore.dev>
In-Reply-To: <215116@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#issuecomment-1424293404
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like many of the dependencies in your package definition aren't being utilized. Just double-check if they are necessary and need to be included in `{native,propagated,}buildInputs`, or if they can be removed entirely.
