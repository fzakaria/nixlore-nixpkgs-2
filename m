From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Thu, 07 Oct 2021 00:54:59 +0000
Message-ID: <140709.c937358714@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-937358714
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LoadCredential definitely solves my problem and I'm quite satisfied with this solution.

> In terms of the original question - allowing configuring the user of the certs - this is not allowed because it complicates how certs can/should be shared across services.

Allow configuring anyone as the owner of the certificates might be a bad idea, but only allow configuring root as the owner shouldn't be a big deal, right?
