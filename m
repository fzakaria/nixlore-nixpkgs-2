From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-replay-source: init at 1.6.12
Date: Wed, 08 Nov 2023 07:28:19 +0000
Message-ID: <252191.c1801234146@nixpkgs.nixlore.dev>
In-Reply-To: <252191@nixpkgs.nixlore.dev>
References: <252191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252191#issuecomment-1801234146
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's this here package.
I can most def reproduce this and have not the slightest idea how this ever built correctly.

My first attempt at fixing failed though (adding `uthash` to `buildInputs`). I'll open a PR once I manage to fix this.
