From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Mon, 16 Nov 2020 13:53:00 +0000
Message-ID: <98541.c728053387@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-728053387
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for all the work on this!

I'm testing this out with a reasonably large macOS package set, and this is the only issue I've run into so far:

~* [`libu2f-host` tests fail with `Segmentation fault: 11`](https://gist.github.com/dhess/9b237322df8facd3792eb014ad1f73c1)~

Can anyone else reproduce this? I'm on 986c2d36da97856f392dd66d265b7646b32fa3b9. The build hosts are running macOS 10.14 and 10.15.
