From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: ocaml: Export mkOcamlPackages again (and a question)
Date: Tue, 22 Sep 2020 15:15:07 +0000
Message-ID: <98472.c696788047@nixpkgs.nixlore.dev>
In-Reply-To: <98472@nixpkgs.nixlore.dev>
References: <98472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98472#issuecomment-696788047
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @vbgl! I haven't previously encountered `lib.makeScope`. I should have looked at the PR for https://github.com/NixOS/nixpkgs/commit/9211bcc7eaf9a0ba25e55eae6a5dad8bab3029ab, since it had information not included in the commit message itself (which I found with `git log`).

The conclusion is that that `mkOcamlPackages` shouldn't be re-exported because its functionality is provided by `overrideScope'`.
