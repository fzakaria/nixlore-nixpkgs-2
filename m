From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Fri, 02 Oct 2020 12:17:39 +0000
Message-ID: <99334.c702701854@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702701854
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a [PR](https://github.com/NixOS/nixpkgs/pull/70981) to check closure sizes in VM tests. This should help to catch unexpected closure size increases by turning them into a build-time error.
