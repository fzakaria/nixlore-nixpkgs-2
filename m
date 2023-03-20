From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Mon, 20 Mar 2023 13:08:26 +0000
Message-ID: <222187.c1476205086@nixpkgs.nixlore.dev>
In-Reply-To: <222187@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#issuecomment-1476205086
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I feel about this. The entire derivation is just copying a bunch of files over, with little to no extra processing - we're not even compressing it here. I'd like to at least get some idea of the rebuild count impact before we do this.
