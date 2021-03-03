From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Wed, 03 Mar 2021 13:47:05 +0000
Message-ID: <114974.c789725343@nixpkgs.nixlore.dev>
In-Reply-To: <114974@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#issuecomment-789725343
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I understand, but `strace` is the only package where evaluation fails when querying for `buildInputs` because of the conditional attribute of `libunwind`. In that example, I would query for `buildInputs` anyway because darwin was not found in the supported platforms (see #114976).
