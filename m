From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 19:07:05 +0000
Message-ID: <133217.c896243201@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-896243201
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it's a good idea to pass trough release_version that way

Do you know who might be able to tell us how to implement it properly? I could expose it as `llvmPackages_*.passthru.release_version` or as `llvmPackages_*.clang.passthru.release_version`.

> I get an HTTP 404 Not Found error for [...]

Changed it to the GitHub link, so it should work for you now
