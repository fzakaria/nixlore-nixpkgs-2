From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 94: mupdf-1.16.1: 1 advisory [5.5]
Date: Tue, 13 Oct 2020 19:53:09 +0000
Message-ID: <100315.c707971673@nixpkgs.nixlore.dev>
In-Reply-To: <100315@nixpkgs.nixlore.dev>
References: <100315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100315#issuecomment-707971673
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a possible DoS when parsing JBIG2 files. Given that updating MuPDF would also require updating a number of downstream packages and EOL for 20.03 is near we can probably close this as WONTFIX.
