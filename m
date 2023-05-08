From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Mon, 08 May 2023 06:17:15 +0000
Message-ID: <230523.c1537814525@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1537814525
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. It would be great to have it run through all the tests to find out which one needs an opt-out to make the majority of them faster.

Although... doesn't have to happen in this PR. Maybe it would be even cleaner to do that in a follow-up PR.
