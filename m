From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 21:05:10 +0000
Message-ID: <99312.c702397246@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702397246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps nix store is read-only on NixOS only.

This likely means that you're not using a sandbox, and nixos by default will use a sandbox.

Either way, going to close in favor of #99310 

I brought over the fixes for darwin
