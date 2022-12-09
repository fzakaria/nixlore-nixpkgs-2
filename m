From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Fri, 09 Dec 2022 10:55:01 +0000
Message-ID: <205127.c1344152562@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1344152562
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `certifi` should fix this automatically, e.g. simply propagate `cacert` as it's in runtime closure anyway.
