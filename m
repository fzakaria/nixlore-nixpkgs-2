From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sun, 23 Oct 2022 09:34:49 +0000
Message-ID: <177273.c1288065666@nixpkgs.nixlore.dev>
In-Reply-To: <177273@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1288065666
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a (at the time new) breakage on _actual_ NixOS systems which IMO probably takes priority over evaluating nixos tests from darwin. I believe one can just ssh to a Linux box and run tests there in the mean time.

This exposing something broken in nix on darwin hopefully incentives someone who has access and cares about darwin to investigate and follow up the bug.
