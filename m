From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Fri, 07 Apr 2023 13:24:46 +0000
Message-ID: <206949.c1500286834@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1500286834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR apparently [introduced](https://hydra.nixos.org/eval/1793112?filter=chicken) over 4k new jobs on Hydra but 1.4k of them [fail](https://hydra.nixos.org/eval/1793195?filter=chicken).   That's not great, as similar persistent failures tend to get in the way.

(I haven't read the long discussion above.)
