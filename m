From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 15 Aug 2022 09:30:04 +0000
Message-ID: <185664.c1214816206@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#issuecomment-1214816206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please set `phases = [ "unpackPhase" "installPhase" ]`, so just the phases required are run, and we're good to go.

phases should never be overwritten and phases that break the package should be disabled instead. Phases that are not required but also don't break anything or take a significant time should be left alone.
