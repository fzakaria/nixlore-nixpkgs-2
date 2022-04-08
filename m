From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jesec-libtorrent failing test
Date: Fri, 08 Apr 2022 20:58:44 +0000
Message-ID: <167854.c1093357772@nixpkgs.nixlore.dev>
In-Reply-To: <167854@nixpkgs.nixlore.dev>
References: <167854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167854#issuecomment-1093357772
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is expecting `EAI_NONAME` to be returned by `getaddrinfo("1.1.1.300")`, but is instead getting `EAI_AGAIN`.

I'm... really not sure how to move forward with this, short of disabling the test.
