From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Electron<18
Date: Mon, 07 Nov 2022 08:34:57 +0000
Message-ID: <199939.c1305259447@nixpkgs.nixlore.dev>
In-Reply-To: <199939@nixpkgs.nixlore.dev>
References: <199939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199939#issuecomment-1305259447
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are at least 14 packages that require Electron < 18, should we drop them as well?

Isn't it better to just mark Electron < 18 packages as insecure via `meta.knownVulnerabilities`? => https://github.com/NixOS/nixpkgs/pull/199990
