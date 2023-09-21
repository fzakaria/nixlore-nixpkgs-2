From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 13:02:59 +0000
Message-ID: <256472.c1729523096@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729523096
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a competing PR https://github.com/NixOS/nixpkgs/pull/256491, which aims to move this forward instead of backward.

My resolution is to maintain sudo-rs as the module that does both sudo-rs and sudo and merge those changes into sudo itself PR after PR.

And also revert the test driver change.
