From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: stop container using backend
Date: Mon, 28 Aug 2023 18:30:02 +0000
Message-ID: <248315.c1696151752@nixpkgs.nixlore.dev>
In-Reply-To: <248315@nixpkgs.nixlore.dev>
References: <248315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248315#issuecomment-1696151752
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a problem (#249332) with some containers because they crash with a coredump when the whole cgroup gets killed.
I filed my own PR (#251600) because I must have overlooked this one.
