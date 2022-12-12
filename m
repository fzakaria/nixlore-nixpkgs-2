From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: skip flaky test, add figsoda as a maintainer
Date: Mon, 12 Dec 2022 23:28:44 +0000
Message-ID: <205850.r1214484273@nixpkgs.nixlore.dev>
In-Reply-To: <205850@nixpkgs.nixlore.dev>
References: <205850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205850#pullrequestreview-1214484273
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it built on x86-darwin locally for me when I updated it and on borg.

It is failing on hydra but not because of this, fails to unpack and times out. https://hydra.nixos.org/build/201298538
