From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlint: Broken Package
Date: Sat, 03 Jul 2021 18:52:53 +0000
Message-ID: <128998.c873453795@nixpkgs.nixlore.dev>
In-Reply-To: <128998@nixpkgs.nixlore.dev>
References: <128998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128998#issuecomment-873453795
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitlint` doesn't work with later `click` releases. We have 8.0.1 and `gitlint` is pinning all releases (affects also `arrow`, I guess). It would requires that `gitlint` is overriding the releases.
