From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.caribou: add patch for CVE-2021-3567
Date: Mon, 02 Aug 2021 00:49:01 +0000
Message-ID: <132323.c890627047@nixpkgs.nixlore.dev>
In-Reply-To: <132323@nixpkgs.nixlore.dev>
References: <132323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132323#issuecomment-890627047
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually wondering if instead we should be bumping to the unstable git version. That has at least been updated to the point that it (supposedly) builds with vala 0.40, which is the oldest version we seem to package. The release we're shipping (0.4.21) was built against vala 0.24 and fails to rebuild with a newer vala.
