From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Sat, 11 Mar 2023 11:00:06 +0000
Message-ID: <217476.c1464885721@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#issuecomment-1464885721
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than removing the binary, you can set the environment variable:

TURBO_BINARY_PATH="${pkgs.turbo}/bin/turbo"
