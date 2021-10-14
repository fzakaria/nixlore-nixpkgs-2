From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: attribute 'gtk3' missing
Date: Thu, 14 Oct 2021 19:55:06 +0000
Message-ID: <141088.c943679495@nixpkgs.nixlore.dev>
In-Reply-To: <141088@nixpkgs.nixlore.dev>
References: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088#issuecomment-943679495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With older `stateVersion`, you are supposed to use `firefox-unwrapped`, `firefox-wayland` is already wrapped:

https://github.com/nix-community/home-manager/blob/13e00b70a42959835190576a80fe9d8ebab062f2/modules/programs/firefox.nix#L122-L126
