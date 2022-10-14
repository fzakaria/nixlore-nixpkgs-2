From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nscd: init, remove nixosTests.resolv
Date: Fri, 14 Oct 2022 09:24:27 +0000
Message-ID: <194916.c1278734937@nixpkgs.nixlore.dev>
In-Reply-To: <194916@nixpkgs.nixlore.dev>
References: <194916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194916#issuecomment-1278734937
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this multiple times exposed it seems to be some flakyness in that lookup call, and it might not be limited to aarch64.
