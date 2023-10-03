From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nload: enable on darwin
Date: Tue, 03 Oct 2023 21:33:55 +0000
Message-ID: <258864.c1745761043@nixpkgs.nixlore.dev>
In-Reply-To: <258864@nixpkgs.nixlore.dev>
References: <258864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258864#issuecomment-1745761043
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoreconfHook` can stay conditional. the point about including the patches everywhere is making it easier to detect that the patch does no longer apply after an update.
