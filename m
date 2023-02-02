From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Permission denied" running `er-patcher`
Date: Thu, 02 Feb 2023 08:52:15 +0000
Message-ID: <214134.c1413357237@nixpkgs.nixlore.dev>
In-Reply-To: <214134@nixpkgs.nixlore.dev>
References: <214134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214134#issuecomment-1413357237
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can't run `er-patcher` from the command line, but changing the launch options within Steam to `er-patcher -c -v -s -- %command%` worked. This should probably be documented.
