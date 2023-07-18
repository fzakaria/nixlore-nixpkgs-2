From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecryptfs
Date: Tue, 18 Jul 2023 03:18:57 +0000
Message-ID: <231554.c1639267962@nixpkgs.nixlore.dev>
In-Reply-To: <231554@nixpkgs.nixlore.dev>
References: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554#issuecomment-1639267962
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ecryptfs-helper` also doesn't evaluate because `python2` is marked as insecure (see e.g. #148779).

@obadz Could you port it to Python3?
