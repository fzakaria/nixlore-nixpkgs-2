From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Thu, 25 Mar 2021 19:33:36 +0000
Message-ID: <104091.c807342258@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-807342258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should also be targeting staging. Not sure if there's value in targeting master since it does an stdenv rebuild anyway, so you're not likely to get any cache hits.
