From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStable: 2.3.12 -> 2.3.14
Date: Sun, 18 Jul 2021 13:25:14 +0000
Message-ID: <130538.c882056265@nixpkgs.nixlore.dev>
In-Reply-To: <130538@nixpkgs.nixlore.dev>
References: <130538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130538#issuecomment-882056265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar tbh I don't know. It seems as it was always used the previosu Nix version as fallback, but this might be because `upload-release.pl` created a release AND updated the Nix expression (without waiting for Hydra). In other words: it might be possible to just use 2.3.14 as fallback, but I'd like @edolstra (or somebody else who feels sufficiently qualified) to confirm.
