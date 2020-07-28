From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] lynis: 2.7.5 -> 3.0.0
Date: Tue, 28 Jul 2020 20:47:35 +0000
Message-ID: <92051.c665274534@nixpkgs.nixlore.dev>
In-Reply-To: <92051@nixpkgs.nixlore.dev>
References: <92051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92051#issuecomment-665274534
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thank you for your vigilance and apologies for the delay.

> A major version bump for a stable release is a tough call, since there can be breaking changes.

A fair point, but the first patch was not merged for a year and a half [because it's a breaking change](https://github.com/CISOfy/lynis/pull/594#issuecomment-480585696). It strikes me as more harmful to merge breaking changes into a prior major version than to merge a major version with breaking changes, especially when upstream was confronted with the same choice and chose to accept the vulnerability. Perhaps we should make the same choice? (We could still apply the second patch, which does not appear to be breaking.)
