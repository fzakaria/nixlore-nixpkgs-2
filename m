From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sun, 19 Feb 2023 15:19:30 +0000
Message-ID: <212930.c1436015865@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436015865
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milahu I did not try those options. But the usefulness of the function is not guaranteed if the user of the function has to constantly be worried about those options, and cannot just use the magnet uri. In my experience now, rqbit and libtorrent based clients (as @L-as has already mentioned) always get the highest peerage.
