From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Wed, 23 Feb 2022 21:52:31 +0000
Message-ID: <152957.c1049249911@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#issuecomment-1049249911
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] darwin runtime errors were caused by having two builds of opencv in the closure - fixed
- [x] some tests had to be disabled for darwin until https://github.com/mapillary/OpenSfM/issues/874 has been fixed
