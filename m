From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 100: steghide-0.5.1: 1 advisory [7.5]
Date: Mon, 22 Mar 2021 09:48:03 +0000
Message-ID: <116923.c803924256@nixpkgs.nixlore.dev>
In-Reply-To: <116923@nixpkgs.nixlore.dev>
References: <116923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116923#issuecomment-803924256
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package is effectively unmaintained upstream: 
- Add a knownVulnerabilities meta attribute, which marks a package as broken. 
- As there is no maintainer: We should consider removing it from unstable altogether.
