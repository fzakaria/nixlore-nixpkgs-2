From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 16 Aug 2020 17:24:02 +0000
Message-ID: <94858.c674553582@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#issuecomment-674553582
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff Awesome that you took this on! I wouldn't worry too much about 32-bit tests. If 64-bit guests work with nested virtualization enabled on the host, I'm good. (This should be the default since Linux 5.1)

@flokli I'm without a laptop for a week. Maybe @tfc can find someone to review in the meantime.
