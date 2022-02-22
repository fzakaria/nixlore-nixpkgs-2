From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrussian-cli: refactor to use lua.withPackages
Date: Tue, 22 Feb 2022 18:03:37 +0000
Message-ID: <161396.c1048068792@nixpkgs.nixlore.dev>
In-Reply-To: <161396@nixpkgs.nixlore.dev>
References: <161396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161396#issuecomment-1048068792
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in #161375, the `wrapProgram` issue is fixed and should not need to be worked around once the fix reaches `master`. It's also not needed in stable, since the commit that introduced the bug was never backported.
