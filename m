From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: remove gnome-settings-daemon
Date: Wed, 03 May 2023 17:00:34 +0000
Message-ID: <229600.c1533394491@nixpkgs.nixlore.dev>
In-Reply-To: <229600@nixpkgs.nixlore.dev>
References: <229600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229600#issuecomment-1533394491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From upstream point of view all the schemas are optional so there should be no issue there. But that is not possible to express with Nix nicely so we hardcode all optional dependencies.
