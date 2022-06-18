From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: split documentation into separate outputs
Date: Sat, 18 Jun 2022 19:43:52 +0000
Message-ID: <173325.c1159547836@nixpkgs.nixlore.dev>
In-Reply-To: <173325@nixpkgs.nixlore.dev>
References: <173325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173325#issuecomment-1159547836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That should be better. Previously documentation was only installed only on linux, now I install it unconditionally.
> 
> Built result on my physical darwin, ofBorg seems to be stuck (or overloaded).

If ofborg is stuck like this it normally means the API request got somehow lost or was incomplete and we need to trigger it manually.
