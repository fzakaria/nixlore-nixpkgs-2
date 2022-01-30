From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Sun, 30 Jan 2022 17:12:00 +0000
Message-ID: <154120.c1025187528@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1025187528
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected the stack size setting breakage to c595d5ed3dd05e278c12e740d32bcb3650b6f069
