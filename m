From: "MichaelPachec0" <MichaelPachec0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: itch
Date: Thu, 31 Aug 2023 03:45:37 +0000
Message-ID: <252457.c1700325771@nixpkgs.nixlore.dev>
In-Reply-To: <252457@nixpkgs.nixlore.dev>
References: <252457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252457#issuecomment-1700325771
X-GitHub-Login: MichaelPachec0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is an issue already posted for this package NixOS/nixpkgs#220844 and there was a PR (NixOS/nixpkgs#248321 which uses a canary build instead) posted.  
Since there is no stable update (the canary builds uses a separate config directory, which is also explained here https://github.com/NixOS/nixpkgs/pull/248321#issuecomment-1674085497 ) this is still a upstream issue.
