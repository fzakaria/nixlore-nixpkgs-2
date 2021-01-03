From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.8.8 -> 1.8.9
Date: Sun, 03 Jan 2021 18:18:26 +0000
Message-ID: <108214.c753656465@nixpkgs.nixlore.dev>
In-Reply-To: <108214@nixpkgs.nixlore.dev>
References: <108214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108214#issuecomment-753656465
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 Within the actual pcloud binary there is a reference to `/usr/bin/wget`. Unfortunately we cannot easily replace that with a nix path without breaking the binary itself. Maybe there are some tools around for tasks like that, don't know.
