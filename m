From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: Add patch to prevent segfault
Date: Mon, 24 Jul 2023 11:17:42 +0000
Message-ID: <244416.c1647715996@nixpkgs.nixlore.dev>
In-Reply-To: <244416@nixpkgs.nixlore.dev>
References: <244416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244416#issuecomment-1647715996
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt, yes this issue did appear in unstable. I saw a core dump and the service failed to start. I knew the original patch couldn't cleanly be applied, which is why I had taken this approach.

The jesec upstream has now accepted a patch that preserves the original authorship. It's probably possible to fetch and apply https://github.com/jesec/rtorrent/commit/8c426e55e2adb3a4a81239188e8a260e8e163106.patch if we want to use a tagged version until a new release is tagged.
