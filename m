From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 12:27:30 +0000
Message-ID: <225401.c1589207134@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589207134
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure where this is located, but adding `patches = [ ... ];` inside `buildComposerProject` will add all added patches into the top level of `out/share/php/package-name/(...)`. Don't think this is expected behaviour.

Add `patches` will apply patches on main `src`. If you want to patch `vendor`, we should add that feature.
