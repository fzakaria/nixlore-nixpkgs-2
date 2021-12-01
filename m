From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Wed, 01 Dec 2021 05:35:41 +0000
Message-ID: <147625.c983305457@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-983305457
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to reuse the `$HOME/changed_files` method as that did address another bug. 

May as well do this separately in case the `skip ci` thing turns out to be problematic for whatever reason.

PR: https://github.com/NixOS/nixpkgs/pull/148099
