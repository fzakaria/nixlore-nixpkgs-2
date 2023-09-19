From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 19 Sep 2023 21:01:02 +0000
Message-ID: <204713.c1726459935@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1726459935
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ctheune I believe the PR is currently intended to use the upstream units; it's just currently missing the line `systemd.packages = [ pkgs.mdadm ];`, which is necessary before merging.
