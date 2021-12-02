From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 00:11:23 +0000
Message-ID: <148219.c984172585@nixpkgs.nixlore.dev>
In-Reply-To: <148219@nixpkgs.nixlore.dev>
References: <148219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148219#issuecomment-984172585
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There also needs a decision to be made on how this is going to be backported to 21.05. We currently have version 3.64 back there, but the [earliest fixed version is 3.68.1](https://www.mozilla.org/en-US/security/advisories/mfsa2021-51/).

Unfortunately they don't list any releases newer than 3.65 on their website -.- https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/NSS_Releases
