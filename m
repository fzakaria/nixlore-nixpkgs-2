From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy 2: custom plugins support
Date: Tue, 13 Aug 2024 16:02:20 +0000
Message-ID: <89268.c2286606013@nixpkgs.nixlore.dev>
In-Reply-To: <89268@nixpkgs.nixlore.dev>
References: <89268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89268#issuecomment-2286606013
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, @thenbe the blog post is not available (cloudflare 502), messing with the sandbox settings should be avoided and the linked PR is just a draft.

The cleanest way in my opinion (currently) is to package a patched Caddy version with Go. This project or one of its forks show how to do that with flakes: https://github.com/pinpox/nixos-caddy-patched
