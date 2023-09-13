From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Wed, 13 Sep 2023 08:36:20 +0000
Message-ID: <252348.c1717190806@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1717190806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing, I am able to get in stage1 for bcachefsSimple but than it crashes a bit later. Still I have the feeling if we merge this it will result unbootable systems. bcachefs now was added to linux-next. Maybe we can soonish see a linux_testing update that actually has bcachefs...
