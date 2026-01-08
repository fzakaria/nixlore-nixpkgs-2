From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 08 Jan 2026 21:13:54 +0000
Message-ID: <216245.c3725829660@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3725829660
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the elevate issue: I see a few issues and a [PR](https://github.com/barneygale/elevate/pull/25) have been created, but with the project being dormant for the past 8 years I don't think it's going to get merged.

I can try to draft up a patch for howdy to use `os.execve` directly instead of `elevate`.
