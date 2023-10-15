From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center crashes when opening Mouse section
Date: Sun, 15 Oct 2023 09:17:58 +0000
Message-ID: <253928.c1763331426@nixpkgs.nixlore.dev>
In-Reply-To: <253928@nixpkgs.nixlore.dev>
References: <253928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253928#issuecomment-1763331426
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing that session wide is not a good idea, it can lead to hard to debug issues when conflicting dependencies are used. Instead, g-c-c should have it added to wrapper, if it is still needed.
