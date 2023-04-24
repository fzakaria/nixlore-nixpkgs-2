From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Mon, 24 Apr 2023 17:09:13 +0000
Message-ID: <227677.c1520538864@nixpkgs.nixlore.dev>
In-Reply-To: <227677@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#issuecomment-1520538864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` is certainly fine, rebuild-wise.  EDIT: 🤔 maybe I was too hasty with this comment?  At the current state I'd estimate practical rebuild impact around 28k builds (discounting aarch64-darwin as it's probably getting a stdenv rebuild anyway).
