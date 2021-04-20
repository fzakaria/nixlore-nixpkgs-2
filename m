From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: 20200515-dev -> 2021.04.06
Date: Tue, 20 Apr 2021 21:41:26 +0000
Message-ID: <119689.c823618368@nixpkgs.nixlore.dev>
In-Reply-To: <119689@nixpkgs.nixlore.dev>
References: <119689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119689#issuecomment-823618368
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's failing to find `getconf`. This appears to be in stdenv on Linux, but not on macOS.
