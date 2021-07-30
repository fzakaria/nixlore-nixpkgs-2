From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Fri, 30 Jul 2021 19:47:34 +0000
Message-ID: <132087.c890116565@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-890116565
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No critique of the approach itself but someone should really fix the dependencies so this doesn't rely on crashing. I have tried running the kubernetes module in the past and it failed somewhere. But this made it impossible to investigate as there where lots of spurious crashes/restarts.
