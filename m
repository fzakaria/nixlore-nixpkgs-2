From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 03 Apr 2022 21:30:43 +0000
Message-ID: <166605.c1086953513@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#issuecomment-1086953513
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll go through all the files I changed with https://github.com/astro/deadnix and squash into their respective commits.

Seems `deadnix` doesn't remove `patch`? 

I've opened a PR (https://github.com/NixOS/nixpkgs/pull/167088) to remove it anyway so 9bf3653cdd3d4c7d2171ba96120a4af6f5c0f94e can be dropped from this PR.
