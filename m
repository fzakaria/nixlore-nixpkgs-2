From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Wed, 06 Apr 2022 20:29:46 +0000
Message-ID: <166452.c1090758910@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090758910
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think this is probably caused by the line https://git.enlightenment.org/legacy/imlib2.git/tree/src/modules/loaders/Makefile.am?h=v1.8.1#n110. Darwin clang apparently doesn't support this. So we either patch it out (not fully understanding why it's there) or disable svg on macos.
