From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename fetchPypi -> fetchFromPyPI
Date: Thu, 18 Nov 2021 08:06:22 +0000
Message-ID: <119896.c972626995@nixpkgs.nixlore.dev>
In-Reply-To: <119896@nixpkgs.nixlore.dev>
References: <119896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119896#issuecomment-972626995
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to make a change I think it is preferable to have it instead generate an url that needs to explicitly be used with a fetcher (fetchurl), the reason being this function does not actually implement a fetcher, only a routine for computing an url.
