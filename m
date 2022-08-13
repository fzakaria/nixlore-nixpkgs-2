From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Sat, 13 Aug 2022 18:14:06 +0000
Message-ID: <185664.r1071986517@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#pullrequestreview-1071986517
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set `phases = [ "unpackPhase" "installPhase" ]`, so just the phases required are run, and we're good to go.
