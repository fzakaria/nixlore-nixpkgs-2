From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/rust: example for disabling tests
Date: Mon, 31 Oct 2022 20:33:14 +0000
Message-ID: <198705.c1297649319@nixpkgs.nixlore.dev>
In-Reply-To: <198705@nixpkgs.nixlore.dev>
References: <198705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198705#issuecomment-1297649319
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`"--skip testname"` is wrong,  it's either `"--skip=testname"` or `"--skip" "testname"`
