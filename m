From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Tue, 02 Feb 2021 18:22:31 +0000
Message-ID: <111525.c771864364@nixpkgs.nixlore.dev>
In-Reply-To: <111525@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#issuecomment-771864364
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The the problem is much larger: any D software will keep references on the compiler, bloating the closure size.
I suppose the issue (and the corresponding fix) should be more general...
