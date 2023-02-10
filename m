From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: mark broken on aarch64-darwin
Date: Fri, 10 Feb 2023 02:47:48 +0000
Message-ID: <215575.c1425101594@nixpkgs.nixlore.dev>
In-Reply-To: <215575@nixpkgs.nixlore.dev>
References: <215575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215575#issuecomment-1425101594
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/buck.aarch64-darwin/all?page=3

Buck was able to built at 2021-06-04, but failed at 2021-06-05 for the some version.

I think a jdk change causes the failure.
