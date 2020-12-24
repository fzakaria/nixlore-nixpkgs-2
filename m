From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Thu, 24 Dec 2020 04:23:58 +0000
Message-ID: <107444.c750733972@nixpkgs.nixlore.dev>
In-Reply-To: <107444@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#issuecomment-750733972
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this should be merged as-is until we have tooling to ensure programmatically (enforced Github Actions maybe?) there's no different versions of the two different versions.

I've added a GitHub Action to this PR to enforce consistency in the generated Markdown files. 


For reference:

* a success run https://github.com/NixOS/nixpkgs/runs/1603678811?check_suite_focus=true
* a failure run https://github.com/NixOS/nixpkgs/runs/1603684254?check_suite_focus=true
