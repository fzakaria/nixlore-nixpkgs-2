From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: Fix tests on darwin
Date: Tue, 16 Mar 2021 19:55:30 +0000
Message-ID: <116162.c800560372@nixpkgs.nixlore.dev>
In-Reply-To: <116162@nixpkgs.nixlore.dev>
References: <116162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116162#issuecomment-800560372
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't been able to reproduce the issue with test_timeout_subsequent. I guess it's a flaky test or something like that.

One solution could be to exclude that particular test for darwin.
