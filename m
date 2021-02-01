From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: version 20.10.2, using --host=fd:// gives socket error
Date: Mon, 01 Feb 2021 15:41:56 +0000
Message-ID: <111578.c770949643@nixpkgs.nixlore.dev>
In-Reply-To: <111578@nixpkgs.nixlore.dev>
References: <111578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111578#issuecomment-770949643
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See reason for the fix: https://github.com/NixOS/nixpkgs/pull/109418#issuecomment-760935552. This issue was originally caused by build misconfiguration (Moby build flags in wrong place perhaps).
