From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 17 Mar 2022 23:11:13 +0000
Message-ID: <147077.c1071777736@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1071777736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to addressing your review, I also made my own decision on the naming: `updateManyAttrsByPath`. This closely resembles the last option `updateAttrsByPaths` from my suggestions in https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1057356279, but I chose to keep the `Many` in there in order to distinguish it from a potential `updateAttrByPath` (which would be too close to `updateAttrsByPath`.
