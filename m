From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: unset GDK_BACKEND with forceWayland
Date: Mon, 14 Feb 2022 17:38:52 +0000
Message-ID: <119804.c1039366546@nixpkgs.nixlore.dev>
In-Reply-To: <119804@nixpkgs.nixlore.dev>
References: <119804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119804#issuecomment-1039366546
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion: https://discourse.nixos.org/t/making-xdg-open-more-resilient/16777

xdg-open is currently subtly broken when used from wrapped or FHS env apps, I want to find a more generic solution.
