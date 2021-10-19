From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Tue, 19 Oct 2021 22:38:59 +0000
Message-ID: <138978.c947157965@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-947157965
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this PR is on hold, can we instead add some kind of warning message for users using a hostname with an underscore? I just encountered a person who had the same issues with NixOS without realizing that NixOS doesn't support underscores in the hostname.
