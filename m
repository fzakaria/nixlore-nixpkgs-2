From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Wed, 28 Apr 2021 18:54:35 +0000
Message-ID: <120903.c828700305@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#issuecomment-828700305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should not be a need to uninstall Xcode to test this. Just build with `--option sandbox true`.
