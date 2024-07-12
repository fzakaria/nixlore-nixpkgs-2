From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yed: cannot build derivation "cannot find zipfile directory"
Date: Fri, 12 Jul 2024 18:09:00 +0000
Message-ID: <107756.c2226121726@nixpkgs.nixlore.dev>
In-Reply-To: <107756@nixpkgs.nixlore.dev>
References: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756#issuecomment-2226121726
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for information for the next one who comes here:

- this was resolved by upgrading the yed package to nixos-unstable
- I guess when yed updates their yed version they automatically remove the old version from the downloads and thats where the problems come from...
