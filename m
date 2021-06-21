From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: apply 'Fix input_type regex for macOS systems' patch
Date: Mon, 21 Jun 2021 13:02:49 +0000
Message-ID: <127516.c865014408@nixpkgs.nixlore.dev>
In-Reply-To: <127516@nixpkgs.nixlore.dev>
References: <127516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127516#issuecomment-865014408
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > We are not evaluating that? 

No, evaluating that file would be import from derivation which breaks eval.
