From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Mon, 17 Jul 2023 18:03:06 +0000
Message-ID: <239587.c1638622321@nixpkgs.nixlore.dev>
In-Reply-To: <239587@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587#issuecomment-1638622321
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, I used size as a heuristic to determine the issue. I discovered that some completion files produce an error message instead of the script, which was the original problem I found in tmuxp. This is why I began working on this pull request.
