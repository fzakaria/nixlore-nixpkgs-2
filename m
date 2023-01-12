From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 22.05.0 -> 22.12.0
Date: Thu, 12 Jan 2023 22:44:04 +0000
Message-ID: <210361.c1381075031@nixpkgs.nixlore.dev>
In-Reply-To: <210361@nixpkgs.nixlore.dev>
References: <210361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210361#issuecomment-1381075031
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `glib`to `buildInputs` resolves the first issue and is indeed the straightforward solution.

As you can't reproduce the second issue it's probably a problem with my theming related configuration. Unfortunately I don't have time to investigate the problem thoroughly right now.
