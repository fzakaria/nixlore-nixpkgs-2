From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Parse as CommonMark
Date: Sat, 05 Jun 2021 21:18:11 +0000
Message-ID: <125838.c855297188@nixpkgs.nixlore.dev>
In-Reply-To: <125838@nixpkgs.nixlore.dev>
References: <125838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125838#issuecomment-855297188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `\bidm\d+|\xa0| |github.com/NixOS/nixpkgs/blob/.+?/lib/` as text filter in Meld to avoid the noise when diffing, I confirmed that it produces essentially the same output. ~~Except for footnote ids which no longer seem to use the provided id. Will need to investigate.~~ Must have misread, the footnotes are put inline by pandoc and the id is elided. It seems to be that way on live version too.
