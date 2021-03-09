From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add the modprobe service
Date: Tue, 09 Mar 2021 17:52:08 +0000
Message-ID: <115584.r607697221@nixpkgs.nixlore.dev>
In-Reply-To: <115584@nixpkgs.nixlore.dev>
References: <115584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115584#pullrequestreview-607697221
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to target staging, as it causes a systemd rebuild.

Also, can you exercise the unit in some VM test? I assume manually starting a `modprobe@….service` should suffice.
