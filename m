From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.14.0 -> 0.14.1; gnunet-gtk 0.13.1 -> 0.14.0
Date: Wed, 24 Mar 2021 21:43:20 +0000
Message-ID: <110606.c806205244@nixpkgs.nixlore.dev>
In-Reply-To: <110606@nixpkgs.nixlore.dev>
References: <110606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110606#issuecomment-806205244
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnunet` upstream seems to have added a dependency to `libsodium`, therefore configure check failed - it tried to compile the header.
