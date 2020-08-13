From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Thu, 13 Aug 2020 13:10:47 +0000
Message-ID: <94315.c673469130@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673469130
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos you where right! My system had an old sway version running in parallel. I don't even know how that could happen, but after a `nix-env -e sway` and then another rebuild it is working now!
