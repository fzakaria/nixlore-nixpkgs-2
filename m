From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.texinfo: fix hash
Date: Sat, 22 Apr 2023 18:49:41 +0000
Message-ID: <227358.c1518727958@nixpkgs.nixlore.dev>
In-Reply-To: <227358@nixpkgs.nixlore.dev>
References: <227358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227358#issuecomment-1518727958
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's weird. I'll check what is going on and flag it to the texlive mailing list – unless I find it was our mistake somewhere in the last 12 months.

The most plausible explanation is that when I rushed to re-add the fixed hashes back (#167026) I re-used the previous hash because the version number was still 6.8. That's why my new fixed hashes PR keys the outputs by revision number, as that is guaranteed to increase when the content changes. Interesting that it took one year for this to surface!
