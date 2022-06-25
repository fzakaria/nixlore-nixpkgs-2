From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Sat, 25 Jun 2022 19:25:41 +0000
Message-ID: <174393.c1166348250@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1166348250
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any opinion on using the vendored / patched version of git vs our upstream git package.

However if the vendored version is introduced, it should be integrated with the gitlab update scripts, since the entire rest of the gitlab updates are automated and updating the git version / hash / patches could easily be forgotten.
