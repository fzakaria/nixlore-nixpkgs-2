From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: goxlr-utility
Date: Fri, 18 Aug 2023 11:07:54 +0000
Message-ID: <243701.c1683753983@nixpkgs.nixlore.dev>
In-Reply-To: <243701@nixpkgs.nixlore.dev>
References: <243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243701#issuecomment-1683753983
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, had some free time during the night and since I wanted to get my GoXLR setup working anyways thought I might as well sort this out. 

For the question: Yup, the `maintainers = [ xxxx ];` requires `xxxx` to be on `maintainers/maintainer-list.nix`. The file itself lists the mandatory/optional fields in the metadata, but basically "a name and at least one contact/identity information" (e.g. a github id). Oh, and the list needs to stay in alphabetical order ^^

Feel free to make PR against this branch, I'll merge it as soon as I notice the PR :)
