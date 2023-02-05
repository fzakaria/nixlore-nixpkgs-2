From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Sun, 05 Feb 2023 20:00:25 +0000
Message-ID: <211991.c1418251010@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1418251010
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit looks interesting. I haven't had the need for such a scheme yet but anyone can have a go a it.

@AndersonTorres here is a follow up. I've also noticed that the ssh client used the same options. With my changes they have now diverged which feels strange. How hard do you think it would be to reconcile both, e.g., have ssh and sshd use the same config (at least partially).
