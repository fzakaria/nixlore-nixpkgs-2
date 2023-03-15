From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libreoffice-fresh: 7.4.2.3 -> 7.5.2.2
Date: Wed, 15 Mar 2023 12:53:49 +0000
Message-ID: <221192.c1469955241@nixpkgs.nixlore.dev>
In-Reply-To: <221192@nixpkgs.nixlore.dev>
References: <221192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221192#issuecomment-1469955241
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to also update the other srcs that a Python script grabs their hashes.. I also removed the patches for the `still` variant. Some more changes and now the `configurePhase` is successful. Haven't tested the full build yet.
