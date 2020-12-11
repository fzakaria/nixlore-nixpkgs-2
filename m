From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix wait_for_window() when X is running as non-root
Date: Fri, 11 Dec 2020 22:21:06 +0000
Message-ID: <106686.c743457772@nixpkgs.nixlore.dev>
In-Reply-To: <106686@nixpkgs.nixlore.dev>
References: <106686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106686#issuecomment-743457772
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait, something's wrong: The new sddm-flavor of the new test doesn't pass on master.  I now realise I had only tested it on 20.09 before creating this PR.  :(
