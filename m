From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Tue, 26 Jan 2021 14:30:06 +0000
Message-ID: <108983.c767578573@nixpkgs.nixlore.dev>
In-Reply-To: <108983@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#issuecomment-767578573
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being unclear.  I meant that a build that worked on 20.09 broke on unstable, because boost is now no longer compiled with MPI support by default.  A simple `boost.override { withMpi = true; }` fixes that but incurs a lengthy boost rebuild.
