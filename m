From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: extraConfig goes first
Date: Thu, 15 Apr 2021 17:51:42 +0000
Message-ID: <119353.c820618592@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353#issuecomment-820618592
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably a better options.

However, I'm not sure how removing the extraConfig option would affect existing configurations. And I didn't want to reduce the changes of this PR being accepted.

The `settings` option could probably be implemented in another PR?
