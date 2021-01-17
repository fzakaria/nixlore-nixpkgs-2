From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Sun, 17 Jan 2021 19:09:21 +0000
Message-ID: <109608.c761863605@nixpkgs.nixlore.dev>
In-Reply-To: <109608@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#issuecomment-761863605
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good intention but normally we do not apply patches conditionally to prevent bit rot. I am not sure if it is okay here.

The patched file is only compiled in on Linux, so it doesn't seem like a problem to me. But I'm not as experienced, so maybe it's a problem here as well.
