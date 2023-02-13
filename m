From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Mon, 13 Feb 2023 07:58:11 +0000
Message-ID: <211867.c1427497040@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1427497040
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've conditioned `autoPatchelfHook` after the `isNixOS` flag, which now defaults to `false`. Would you please test again?
