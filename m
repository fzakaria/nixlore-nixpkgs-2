From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: mark insecure
Date: Mon, 14 Mar 2022 07:21:49 +0000
Message-ID: <163674.c1066457286@nixpkgs.nixlore.dev>
In-Reply-To: <163674@nixpkgs.nixlore.dev>
References: <163674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163674#issuecomment-1066457286
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to backport this, really.  The version in 21.11 is older (and thus surely not affected) and marked as broken (that's why the conflict).  And I find it unlikely that we'd backport any updates to it.
