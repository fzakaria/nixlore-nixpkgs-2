From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Fri, 18 Dec 2020 15:42:19 +0000
Message-ID: <97023.c748164161@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-748164161
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, turns out that `triggerPath` might be needed after all, as it doesn't give infinite recursion before https://github.com/NixOS/nixpkgs/pull/97023/commits/8dea4df90323c43f9cc86a629f1581b91866e11d!
