From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.11] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 25 Jan 2022 19:48:02 +0000
Message-ID: <156073.c1021548481@nixpkgs.nixlore.dev>
In-Reply-To: <156073@nixpkgs.nixlore.dev>
References: <156073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156073#issuecomment-1021548481
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have a case where that happens in otherwise valid configurations (that don't rely on other surprising behaviour)? if so we should revert in 21.11.
