From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Sun, 21 Mar 2021 02:28:09 +0000
Message-ID: <115590.c803501365@nixpkgs.nixlore.dev>
In-Reply-To: <115590@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#issuecomment-803501365
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small user report: I was looking for a module to help set up iscsi and found this and tried it out. I rebased it on nixos-20.09.

I'm doing the simplest possible thing: starting an initiator for one remote volume, manually, not at boot time (so only using `services.openiscsi`). Everything worked fine for me.

If I may make the smallest nitpick: `/etc/iscsi/initiatorname.iscsi` is missing a trailing newline.
