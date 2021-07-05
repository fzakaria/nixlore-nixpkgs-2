From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-21.05] Kernels 2021-06-28
Date: Mon, 05 Jul 2021 19:48:53 +0000
Message-ID: <129349.c874301181@nixpkgs.nixlore.dev>
In-Reply-To: <129349@nixpkgs.nixlore.dev>
References: <129349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129349#issuecomment-874301181
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested 5.10.47-hardened1 in two x86_64 vmware guests and it seemed to work fine.

I was motivated to test this because 5.10.45 seemed to be _not_ fine (something caused the CPU to halt within a day).
