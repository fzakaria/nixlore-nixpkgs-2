From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin is missing pgrep and pkill
Date: Mon, 11 Oct 2021 12:03:57 +0000
Message-ID: <141157.c939966605@nixpkgs.nixlore.dev>
In-Reply-To: <141157@nixpkgs.nixlore.dev>
References: <141157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141157#issuecomment-939966605
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it is better for the commands to be entirely missing than to be present but behave incorrectly.

I did not hit any issues with them missing as dependencies of something else, I just needed to use `pgrep` on macOS, and found out it wasn't part of `nixpkgs.procps` as it is on Linux.
