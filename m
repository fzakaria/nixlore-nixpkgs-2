From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubenetes containerd does not build
Date: Fri, 27 Aug 2021 04:53:41 +0000
Message-ID: <123739.c906924143@nixpkgs.nixlore.dev>
In-Reply-To: <123739@nixpkgs.nixlore.dev>
References: <123739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123739#issuecomment-906924143
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably related to https://github.com/NixOS/nixpkgs/issues/84312 From what I can see, up to containerd 1.5.5, there's a `%h` in one of the dependencies which potentially messes with the hash of the archive. This seems fixed in the latest `main` branch though.
