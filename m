From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: init
Date: Fri, 10 Feb 2023 14:56:00 +0000
Message-ID: <214396.c1425920204@nixpkgs.nixlore.dev>
In-Reply-To: <214396@nixpkgs.nixlore.dev>
References: <214396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214396#issuecomment-1425920204
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we also enable `systemd-repartd.service` in stage-2 ? or is `systemd-repart.service` only supposed to run in the initrd? Upstream seems to ship it in both as far as I can see:
https://github.com/systemd/systemd/blob/main/units/systemd-repart.service.in
