From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Proper unit file parser and clean/fix lower part of the script
Date: Thu, 27 Jan 2022 16:28:34 +0000
Message-ID: <154809.r865125822@nixpkgs.nixlore.dev>
In-Reply-To: <154809@nixpkgs.nixlore.dev>
References: <154809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154809#pullrequestreview-865125822
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
- Perl changes seem OK
- Config::IniFiles is a stable and maintained package
- Tests in `switch-test.nix` pass, and coverage seems good

(It would be nice if someone who knows this part of nixos better than me could have a closer look)

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
