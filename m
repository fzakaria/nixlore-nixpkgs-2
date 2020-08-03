From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: fix https redirect
Date: Mon, 03 Aug 2020 09:33:02 +0000
Message-ID: <94551.r459884496@nixpkgs.nixlore.dev>
In-Reply-To: <94551@nixpkgs.nixlore.dev>
References: <94551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94551#pullrequestreview-459884496
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I basically agree with what @aanderse said. Just for the record, I was thinking about dropping the current SSL configuration altogether as it's imposing a given configuration on the user rather than leaving it up to him/her: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410188690

@dadada I think we should also document this service in the 20.09 release notes as the service changed from single-site to multi-site and this may break existing configuration.

Reviewed-by: 1000101 <1000101@users.noreply.github.com>
