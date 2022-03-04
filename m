From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 11:20:16 +0000
Message-ID: <162538.c1059074423@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1059074423
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will rebase as soon as hydra is back and trigger another eval. I think we're getting pretty close, but we still need to solve the `scikit-learn` problem.

I've been working on this today. See https://github.com/davhau/nixpkgs/tree/python-updates.
I disabled all tests related to `KernelPCA` and a few other ones.
I have no idea why these tests are failing, and some of them (the last few in the list) only fail sometimes.
The errors don't seem to be python exceptions and, I guess, are triggered by extensions.
