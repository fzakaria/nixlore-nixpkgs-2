From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix flaky test and run tests as group
Date: Fri, 30 Jul 2021 17:03:04 +0000
Message-ID: <132087.c890029693@nixpkgs.nixlore.dev>
In-Reply-To: <132087@nixpkgs.nixlore.dev>
References: <132087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132087#issuecomment-890029693
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert @johanot Could one of you review this PR, please?  It fixes the flaky kubernetes tests by changing the systemd services to keep trying to restart forever.
