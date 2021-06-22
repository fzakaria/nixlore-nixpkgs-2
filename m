From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: updates
Date: Tue, 22 Jun 2021 13:51:39 +0000
Message-ID: <127173.c866002757@nixpkgs.nixlore.dev>
In-Reply-To: <127173@nixpkgs.nixlore.dev>
References: <127173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127173#issuecomment-866002757
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse That's weird, I tested your PR and built `kodi.withPackages (p: [ p.jellyfin ])` without issue. I haven't done any extensive testing of the Jellyfin addon, but the addon could be activated and I could see the settings menu, and could list the users of my own Jellyfin server
