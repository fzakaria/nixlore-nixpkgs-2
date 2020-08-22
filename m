From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescuetime: 2.16.2.1 -> 2.16.3.1
Date: Sat, 22 Aug 2020 00:38:44 +0000
Message-ID: <95883.c678567884@nixpkgs.nixlore.dev>
In-Reply-To: <95883@nixpkgs.nixlore.dev>
References: <95883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95883#issuecomment-678567884
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk I retested after applying your suggestion and discovered that I'd goofed the `url`. Essentially,

https://www.rescuetime.com/installers/rescuetime_2.16.3.1_amb64.deb # was this
https://www.rescuetime.com/installers/rescuetime_2.16.3.1_amd64.deb # now this

No doubt that was causing the issue with the hashes that you were seeing.

I've rebased the 3 commits to tidy up.
