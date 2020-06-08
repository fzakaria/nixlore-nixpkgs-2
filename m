From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 08 Jun 2020 20:06:04 +0000
Message-ID: <89793.c640857772@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-640857772
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I appreciate the effort to try and bump binutils, I have a few comments:
1. It's not great that you chose to rewrite the previous patches and submit them without any authorship of the work that was done before to try and get this to land.
2. Not sure the right approach is to go about reverting upstream commits. I recommend you go ask their mailing list so that, if not now in the future, we can avoid needing to maintain downstream patches.
3. If you need someone to test things that requires lots of rebuilds ping me on IRC.
