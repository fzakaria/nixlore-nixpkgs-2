From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Thu, 11 Mar 2021 07:48:56 +0000
Message-ID: <114241.c796539017@nixpkgs.nixlore.dev>
In-Reply-To: <114241@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#issuecomment-796539017
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `${backend}.sleep(1)` for podman/docker as calling `cntr` instantly after service start can trigger race condition.
