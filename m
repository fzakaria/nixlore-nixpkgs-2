From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris: 0.13.5 -> 0.14.0
Date: Thu, 16 Mar 2023 00:10:54 +0000
Message-ID: <203146.c1471010912@nixpkgs.nixlore.dev>
In-Reply-To: <203146@nixpkgs.nixlore.dev>
References: <203146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203146#issuecomment-1471010912
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the different deps hash was due to different vendoring on darwin. 
Sadly still fails to build on Darwin after getting a correct hash, and as i don't have a mac to test with, I'm marking this broken on mac.
