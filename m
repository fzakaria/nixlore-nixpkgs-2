From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 10:00:31 +0000
Message-ID: <240982.r1509522186@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#pullrequestreview-1509522186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for starting this effort. This is my first review, primarily of the module. I have not looked at the tests, or the config check patch yet.

I'm also toying with the idea of supporting multiple instances for both translator types, wdyt?

Edit: See https://github.com/NixOS/nixpkgs/pull/240576/files#diff-628cfa6a677e3217387f1d0e3c820caaf0ea6eb5a874f673dfd92b80b0d11315R11
