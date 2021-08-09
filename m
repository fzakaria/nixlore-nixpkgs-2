From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Mon, 09 Aug 2021 02:59:01 +0000
Message-ID: <128154.c894919816@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-894919816
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick update here with the fact that there is a draft PR about updating this.
#133202 
There are some minor changes still to be made, but it's almost ready for merge.
What was done with the bower thing is that in a nix-shell, you get nixpkgs 18.03 to get node_4 and then it seems to work.
If anybody has time to test this of course, it would be nice.
The fixes already mentioned in the PR should be done today. I'm thinking of merging it soon, unless somebody wants more time to test.
