From: "robintown" <robintown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 14:14:49 +0000
Message-ID: <165043.c1073951057@nixpkgs.nixlore.dev>
In-Reply-To: <165043@nixpkgs.nixlore.dev>
References: <165043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165043#issuecomment-1073951057
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what happened is that 5.15rc4 and all other 5.15 tags branch off from master in between 5.15rc3 and 8a03e56b253e9, which is why the only tag git describe finds in the commit's tree is rc3
