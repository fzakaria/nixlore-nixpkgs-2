From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Mon, 30 Aug 2021 03:26:33 +0000
Message-ID: <132287.c907985186@nixpkgs.nixlore.dev>
In-Reply-To: <132287@nixpkgs.nixlore.dev>
References: <132287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132287#issuecomment-907985186
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@humancalico unfortunately I haven't been able to identify the problem you describe. You said you tried to run a server but it was failing. How exactly was it failing?

`bin/jetty.sh` is largely incompatible with NixOS as-is. Perhaps the problem stems from missing environment variables, but I don't see what your `modifiedJetty` fixes.

Note: Whatever change may come to jetty as a result of this won't happen on this PR. This PR is only to backport jetty from the master branch, to address a CVE.
