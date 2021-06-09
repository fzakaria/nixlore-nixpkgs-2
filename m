From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: remove
Date: Wed, 09 Jun 2021 12:11:21 +0000
Message-ID: <126192.c857641149@nixpkgs.nixlore.dev>
In-Reply-To: <126192@nixpkgs.nixlore.dev>
References: <126192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126192#issuecomment-857641149
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we used another action it would still really need another token as the default token doesn't trigger PR actions which is why the current `rebase` command is using a close/reopen workaround.
