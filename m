From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/plasma5: 5.24.0 -> 5.24.3
Date: Thu, 17 Mar 2022 21:27:46 +0000
Message-ID: <164384.c1071516029@nixpkgs.nixlore.dev>
In-Reply-To: <164384@nixpkgs.nixlore.dev>
References: <164384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164384#issuecomment-1071516029
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiny change, the inputs for `plasma-mobile` seem to be carefully organized so I just pushed a change that moves `networkmanager-qt` up to the rest of the KDE stuff, everything else should still be the same :)

I'm also wondering if it would be a good idea to test the `plasma-mobile` stuff just to make sure it still works; this PR doesn't change much but some changes were required and I don't know how to test them aside from making sure that everything still builds.
