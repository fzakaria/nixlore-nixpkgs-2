From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gitrs: init at 0.3.6
Date: Wed, 21 Jun 2023 13:31:55 +0000
Message-ID: <238858.c1600842840@nixpkgs.nixlore.dev>
In-Reply-To: <238858@nixpkgs.nixlore.dev>
References: <238858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238858#issuecomment-1600842840
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto great feedback! I've opened this issue (https://github.com/mccurdyc/gitrs/issues/2) to ensure this is considered!

I did have some thoughts on autoremoval

- https://github.com/mccurdyc/gitrs/blob/eef037029b4667561efecfad59055e6d5504f4a6/src/fs.rs#L37
- "`sync --archive` - archives repositories, to `$GITRS_ROOT/.archived`"

But I agree there is still a missing case where maybe instead of the specificity of the first point checking for uncommitted changes, you could set a `--always-prompt-before-removal` flag or the equivalent!
