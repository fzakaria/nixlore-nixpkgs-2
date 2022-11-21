From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 21 Nov 2022 10:45:31 +0000
Message-ID: <189977.c1321856222@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1321856222
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a merge with a recent(ish) staging (when I started working on it again), and was able to verify a build on `aarch64-darwin` with these changes.

Swift has since released 5.7.1, but we can do that separately.
