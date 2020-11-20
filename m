From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Why is pam_unix required, even if unixAuth = false
Date: Fri, 20 Nov 2020 20:25:24 +0000
Message-ID: <104346.c731390440@nixpkgs.nixlore.dev>
In-Reply-To: <104346@nixpkgs.nixlore.dev>
References: <104346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104346#issuecomment-731390440
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our whole PAM situation is in dire need of a refactor, and much more tests.

See https://github.com/NixOS/nixpkgs/pull/90490#discussion_r441150921 for pointers and https://github.com/NixOS/nixpkgs/issues/90640 for details.

I'm pretty sure there are some interesting corner cases not handled properly.
