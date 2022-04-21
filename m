From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nitter: many profiles fail to load with "Invalid unicode byte sequence"
Date: Thu, 21 Apr 2022 04:37:57 +0000
Message-ID: <169525.c1104699804@nixpkgs.nixlore.dev>
In-Reply-To: <169525@nixpkgs.nixlore.dev>
References: <169525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169525#issuecomment-1104699804
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I rolled back to the previous generation to verify things were not broken there, then restored to the latest generation and the problem was gone.  (Previously, just restarting the service did not fix it.)

Maybe I don't understand nix 🌞.  Sorry for the pings!
