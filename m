From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Tue, 06 Apr 2021 17:42:42 +0000
Message-ID: <118454.c814308283@nixpkgs.nixlore.dev>
In-Reply-To: <118454@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#issuecomment-814308283
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not made significant progress on this topic and I'm not sure I will in a timely manner. Maybe someone with more experience of the Python ecosystem/pandas could take a look and have more success than me.

In the meantime to unblock the situation I have updated the PR to introduce `hdf5_1_10` so it can be used with `python3Packages.tables` to avoid segfault in the test suite of `python3Packages.pandas`.
