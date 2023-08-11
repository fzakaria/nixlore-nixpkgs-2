From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Fri, 11 Aug 2023 13:12:51 +0000
Message-ID: <248437.r1573632057@nixpkgs.nixlore.dev>
In-Reply-To: <248437@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#pullrequestreview-1573632057
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

Thank you once again for your valuable contribution.

However, there is an issue in the way you're attempting to introduce those software packages into `nixpkgs`. The 3 PRs you've submitted (https://github.com/NixOS/nixpkgs/pull/248430, https://github.com/NixOS/nixpkgs/pull/248431, https://github.com/NixOS/nixpkgs/pull/248437) need to be thoroughly reevaluated.

Creating a separate PR for each package is problematic, as it leads to code duplication. For instance, in the process of packaging `lcsync`, you've included `lcrq`, even though there's already a PR for `lcrq`.

We kindly request you to clean up this redundancy, and you can do this in one of two ways:

1. **Single PR Method:** Create one consolidated PR with 3 commits, containing `librecast`, `lcrq`, and `lcsync`.
2. **Multiple PR Method:** If you prefer multiple PRs, each containing only one single software, then please ensure that you wait for the merge of one before submitting the next. This will help to avoid duplicating code.

Thank you for your cooperation!
