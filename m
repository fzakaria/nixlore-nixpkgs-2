From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nushell0_75: init at 0.75.0
Date: Tue, 07 Feb 2023 03:37:11 +0000
Message-ID: <214904.c1420151916@nixpkgs.nixlore.dev>
In-Reply-To: <214904@nixpkgs.nixlore.dev>
References: <214904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214904#issuecomment-1420151916
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my understanding is that they do not have a notion of backports or "supported releases"; they do have bugfixes, e.g. `0.72.1`, but I cannot find one of these coming after the next minor release.

I am uncomfortable with the current state of stable, since we are pinning to a relatively old and unsupported version. I understand that just upgrading to `0.75.0` is not in line with our stability guarantee, and am open to other options, but think we must do something.

> If you need this newer version on 22.11, why not just overrideAttrs in your configurations?

building nushell is pretty slow and painful, so I am quite keen to get this into the build cache.
