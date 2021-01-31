From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sun, 31 Jan 2021 18:35:49 +0000
Message-ID: <104091.c770428223@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-770428223
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Hydra has an easy way to show diff between two evaluations.  Default is to diff against the previous one of the same jobset, but you can choose any pair.  For example, latest staging-next against latest master: https://hydra.nixos.org/eval/1645790?compare=trunk
