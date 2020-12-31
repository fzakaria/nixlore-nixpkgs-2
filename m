From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: add update script
Date: Thu, 31 Dec 2020 11:42:29 +0000
Message-ID: <108029.c752934289@nixpkgs.nixlore.dev>
In-Reply-To: <108029@nixpkgs.nixlore.dev>
References: <108029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108029#issuecomment-752934289
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea, I knew we needed such a script but I didn't know how to do it. I ran the script, my results are consistent with yours

A quick suggestion from my experience looking at a few brave PRs: the list of shared objects has to be maintained by hand. An easy way to know if it's good is to just run `brave --version`: if there's something missing it will crash, otherwise it just exits. I believe ofborg runs installCheck; we could put it in there so that we know immediately if it's good or not.

![Capture d’écran de 2020-12-31 12-39-21](https://user-images.githubusercontent.com/15657735/103409070-600a4d00-4b65-11eb-961b-aa63092f2363.png)

Edit: whoops, this isn't well cropped.
