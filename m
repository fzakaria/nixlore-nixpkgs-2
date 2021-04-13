From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 19:47:56 +0000
Message-ID: <119281.c819007877@nixpkgs.nixlore.dev>
In-Reply-To: <119281@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#issuecomment-819007877
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like the issue stemmed from environment. I've moved over to the `wrapAppImage` helper and gotten it working (in a more elegant way, to boot). I think what was happening was that the dependencies of running AppImages were missing from the dependencies list, something automatically handled by `wrapAppImage`. It now builds and runs perfectly on my NixOS main workstation.
@SuperSandro2000 @hjones2199
