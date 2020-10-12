From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Mon, 12 Oct 2020 16:39:23 +0000
Message-ID: <100155.r506769964@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#pullrequestreview-506769964
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM - however, we shouldn't backport this to 20.09 IMHO.

Let it sink in unstable, let's see what parts of the module system make use of it, so we have the time to do necessary changes on it - if we see the need for it.

Reviewed-by: flokli <flokli@users.noreply.github.com>
