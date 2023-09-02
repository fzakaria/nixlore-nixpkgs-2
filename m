From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Sat, 02 Sep 2023 16:28:59 +0000
Message-ID: <214840.c1703882264@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1703882264
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if this is the direction we want to proceed in, it may be worth exposing `nextcloud.{23,24,25}` and moving away from `nextcloud{23,24,25}`?

This won't work because Nix does not recurse in subattributes starting with digits, this is a known Nix bug.
