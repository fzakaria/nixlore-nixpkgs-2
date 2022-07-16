From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cri-o: removed defaultText of internal package-option.
Date: Sat, 16 Jul 2022 12:15:53 +0000
Message-ID: <181722.r1040988926@nixpkgs.nixlore.dev>
In-Reply-To: <181722@nixpkgs.nixlore.dev>
References: <181722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181722#pullrequestreview-1040988926
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like this was added by accident in a treewide PR, it is internal so it doesn't even need `defaultText`.

Please change this to remove the `defaultText` instead.
