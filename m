From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 96: sympa-6.2.56: 1 advisory [7.8]
Date: Sun, 08 Nov 2020 23:41:24 +0000
Message-ID: <102900.c723683998@nixpkgs.nixlore.dev>
In-Reply-To: <102900@nixpkgs.nixlore.dev>
References: <102900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102900#issuecomment-723683998
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't 100% say I understand what's going on but the NixOS module for Sympa does not use any setuid wrappers so this can probably be marked false positive? See also #90995.
