From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Zettlr
Date: Wed, 23 Sep 2020 16:40:03 +0000
Message-ID: <98123.c697665021@nixpkgs.nixlore.dev>
In-Reply-To: <98123@nixpkgs.nixlore.dev>
References: <98123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98123#issuecomment-697665021
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i took a look at it. The reason I used the deb rather than the repo was because the deb is the result of `yarn run release:linux`. This step creates a asar file which basically contains all the JavaScript except electron (and pandoc), so that is convenient.

I took a look at your code, and it might be because you are using `electron` instead of `electron_9`. I can't try it myself atm.
