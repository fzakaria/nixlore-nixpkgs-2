From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: separate sources into subdir
Date: Fri, 07 Jul 2023 13:33:58 +0000
Message-ID: <242039.c1625424495@nixpkgs.nixlore.dev>
In-Reply-To: <242039@nixpkgs.nixlore.dev>
References: <242039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242039#issuecomment-1625424495
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks the build without more adjustments. also not sure it's even worth doing considering that we will not have a `target` directory besides `src` for outputs or anything like that. the worst you'll get right now is a `result` symlink.
