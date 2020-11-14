From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sat, 14 Nov 2020 20:58:59 +0000
Message-ID: <103748.r530604351@nixpkgs.nixlore.dev>
In-Reply-To: <103748@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#pullrequestreview-530604351
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes all look fine to me, but I'd suggest:

- amend the first commit to avoid `ifEnable` in the code you've added

and one of:

- remove the second commit (I don't see why we need to fix the existing code)
- change the second commit message to 'chicken: ...' to be consistent
