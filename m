From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: ensure that we only apply touchpad options to touchpads
Date: Thu, 18 Jun 2020 10:33:43 +0000
Message-ID: <90635.r433153385@nixpkgs.nixlore.dev>
In-Reply-To: <90635@nixpkgs.nixlore.dev>
References: <90635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90635#pullrequestreview-433153385
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with libinput enabled on:
 - computer with only mouse
 - laptop with touchpad
 - laptop with touchpad and mouse

Did the right thing in all cases, and the "Failed to set scroll to twofinger" errors are now gone. Nice!

Reviewed-by: pwetzel <pwetzel@users.noreply.github.com>
