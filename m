From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oomd: monitor some slices by default
Date: Fri, 14 Apr 2023 00:17:28 +0000
Message-ID: <225747.c1507759178@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747#issuecomment-1507759178
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User slices are problematic and depend on a proper launcher and terminals that support launching everything in cgroups. Should likely only be a default, when on KDE and GNOME, but nowhere else.

cc @jtojnar @K900
