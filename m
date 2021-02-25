From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing relies on insecure version of go
Date: Thu, 25 Feb 2021 07:23:37 +0000
Message-ID: <113906.c785679074@nixpkgs.nixlore.dev>
In-Reply-To: <113906@nixpkgs.nixlore.dev>
References: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906#issuecomment-785679074
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this as a larger failure in the maintenance of the Go package itself.
We _know_ that only the two latest Go releases are supported and we roughly know the release schedule of Go so I think this could have been entirely prevented by having a process at NixOS release branch-off.
