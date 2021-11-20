From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 09:11:10 +0000
Message-ID: <146737.r811814270@nixpkgs.nixlore.dev>
In-Reply-To: <146737@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737#pullrequestreview-811814270
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move the fetch to the package. It doesn't belong in `top-level`.

Also, your override wouldn't work anyways,
