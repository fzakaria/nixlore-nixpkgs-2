From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: btrfs-assistant
Date: Wed, 17 May 2023 16:31:01 +0000
Message-ID: <232444.c1551719760@nixpkgs.nixlore.dev>
In-Reply-To: <232444@nixpkgs.nixlore.dev>
References: <232444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232444#issuecomment-1551719760
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started packaging btrfs-assistant, currently I am blocked by the fact that I cannot find the following libraries as required by btrfs-assistant:

- libqt5core5a 
- libbtrfs-dev 
- libbtrfsutil-dev

`libqt5core5a` might be provided by qttools, but I'm not exactly sure.
