From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Sun, 16 Oct 2022 16:32:22 +0000
Message-ID: <186857.c1280004050@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#issuecomment-1280004050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They're defined via unit files by the packages themselves and NixOS only reloads them on activation.

When would you expect them to be reloaded other than on activation?


> I think we should go with my initial plan for now.

Would not that also not reload the services, in addition to worsening the global contamination?
