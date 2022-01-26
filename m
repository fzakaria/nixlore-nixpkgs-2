From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix local privilege escalation in pkexec
Date: Wed, 26 Jan 2022 07:56:06 +0000
Message-ID: <156750.c1021949737@nixpkgs.nixlore.dev>
In-Reply-To: <156750@nixpkgs.nixlore.dev>
References: <156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156750#issuecomment-1021949737
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to exploit the vulnerability, and this patch appears to fix it for me. On sidenote, I think adding a requirement that `argc >= 1` to `wrapper.c` could make sense, and I think I will do that in another pull request.
