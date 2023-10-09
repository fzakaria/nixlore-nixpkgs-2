From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.72.1 -> 1.73.0
Date: Mon, 09 Oct 2023 17:58:16 +0000
Message-ID: <259989.c1753427631@nixpkgs.nixlore.dev>
In-Reply-To: <259989@nixpkgs.nixlore.dev>
References: <259989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259989#issuecomment-1753427631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing — usually we stick to the same LLVM as Rust upstream, but we don't have LLVM 17 yet (see https://github.com/NixOS/nixpkgs/pull/258614).  IIRC we've been an LLVM behind for Rust before and it hasn't caused any problems.
