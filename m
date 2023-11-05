From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOT A NIXPKGS BUG nor the cause of any failure stdenv: `pop_var_context: head of shell_variables not a function context`
Date: Sun, 05 Nov 2023 13:51:48 +0000
Message-ID: <214822.c1793743994@nixpkgs.nixlore.dev>
In-Reply-To: <214822@nixpkgs.nixlore.dev>
References: <214822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214822#issuecomment-1793743994
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, you're right. It's the combination of the `set -e` + grep failing. Thanks.

Please try to be polite.
