From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: add small blurb for first time contributors
Date: Wed, 10 May 2023 15:35:46 +0000
Message-ID: <230994.r1420921461@nixpkgs.nixlore.dev>
In-Reply-To: <230994@nixpkgs.nixlore.dev>
References: <230994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230994#pullrequestreview-1420921461
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Just stack commits on top, no need to discuss potential changes comments if the direction is clear. It's easier to work in actual code than pass things back and forth in comments. You can still rewrite history before merging.

A general tip on phrasing: use imperative if someone should do something. It uses fewer words and conveys the relevant information without fluff. Also try to use short sentences, roughly one per instruction. (Sometimes numbered or bulleted lists help keeping overview if each instruction needs a bit more text.)

Example: To add yourself as a maintainer, make a separate commit in the maintainers file. Then reference yourself in the changes for the package.

Another thing: I'm not sure if we should lump together contributing to Nixpkgs and NixOS. While there is a lot of overlap in many aspects, these are distinct projects with separate manuals and slightly different processes. They just happen to live in one repository because that makes a few things easier.
