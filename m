From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An infinite recursion in `nix.settings`
Date: Sun, 08 Jan 2023 13:35:12 +0000
Message-ID: <181427.c1374837647@nixpkgs.nixlore.dev>
In-Reply-To: <181427@nixpkgs.nixlore.dev>
References: <181427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181427#issuecomment-1374837647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`max-jobs` is a proper option. According to the manual, `min-free` would also have to be added, so this issue doesn't seem to have been resolved yet.
