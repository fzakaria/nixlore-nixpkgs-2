From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 6.1.9-unstable-2022-12-29 -> 6.1.3-unstable-2023-02-01
Date: Thu, 02 Feb 2023 22:03:37 +0000
Message-ID: <214265.c1414435049@nixpkgs.nixlore.dev>
In-Reply-To: <214265@nixpkgs.nixlore.dev>
References: <214265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214265#issuecomment-1414435049
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for offering to do the bumping. 
You can probably save on updating stuff in several places if you instead create another package with a normal kernel (making sure it isn't built by Hydra), and pass it to the bcachefs package as the kernel argument. Makes it easy for people to switch it out with their own, too.
