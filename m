From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add missing tools
Date: Sun, 31 May 2020 19:41:44 +0000
Message-ID: <89195.c636518747@nixpkgs.nixlore.dev>
In-Reply-To: <89195@nixpkgs.nixlore.dev>
References: <89195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89195#issuecomment-636518747
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. It builds fine on my local machine (NixOS 20.03, Linux 5.6.14, ZFS) and breaks on my remote builder (NixOS 20.03, Linux 5.6.14, ext4 in a KVM).

Unless we find the culprit, I'd suggest to skip the flaky test.
