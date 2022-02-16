From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 03:26:03 +0000
Message-ID: <160252.c1041058077@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041058077
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > qutebrowser is failing to build `qtwebengine`, which appears to be another instance of a build’s failing because it includes a file named `VERSION` and then tries to include `version` and gets the wrong one.
>
> cc #155458

Thanks! I knew there was an issue out there for that problem, but I didn’t have much luck finding it. Unlike `clang` and `<version>`, apparently. 🙃
