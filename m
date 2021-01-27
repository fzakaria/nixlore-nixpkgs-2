From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 20:04:53 +0000
Message-ID: <100655.c768543453@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768543453
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libraries in `/nix` should work, if only because we special-case it already (although that's never really been fully tested). Libraries in random places like `/opt` should in principle work but are quite newly-added.

How weird is weird? Directories that the FHS reserves for purposes other than libraries (like `/run` and `/var`) are the least likely to work.
