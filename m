From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Sun, 20 Jun 2021 15:02:20 +0000
Message-ID: <127245.c864567746@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864567746
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lunik1 first of all, thanks for your effort brining this module upstream! I will try to look into your module this evening but it sure looks promising!

Regarding Parity and Content Files, Snapraid gives some insight in the FAQ (https://www.snapraid.it/faq#fcontent), it might be a good idea to reflect this info in the module description (e.g. that the parity file will be as big as the largest disk in your array and that the content files can reside on multiple places (not only the parity disk) to provide redundancy of the information.
We could even think of setting the contentFiles by default to reside on all raid disks plus /var/ or something, just like you write in the example.

Anyway this is not mandatory for this PR to be merged, just would be a cool addition
