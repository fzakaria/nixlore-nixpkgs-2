From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.localzone: Downgrade dnspython dependency
Date: Sun, 04 Oct 2020 15:01:09 +0000
Message-ID: <99496.r501631571@nixpkgs.nixlore.dev>
In-Reply-To: <99496@nixpkgs.nixlore.dev>
References: <99496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99496#pullrequestreview-501631571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Libraries cannot use a different version. If it is not compatible with the current `dnspython` it needs to be marked as broken.
