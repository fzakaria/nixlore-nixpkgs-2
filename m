From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: Allow string paths
Date: Mon, 28 Jun 2021 21:05:57 +0000
Message-ID: <128097.c870041549@nixpkgs.nixlore.dev>
In-Reply-To: <128097@nixpkgs.nixlore.dev>
References: <128097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128097#issuecomment-870041549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm fair enough. This breaks cases like this one, which looks like https://github.com/NixOS/nixpkgs/blob/e16f96df11cd40c5dadfb933b1f06aee737eab77/nixos/modules/services/networking/pleroma.nix#L118-L119. There's no way for Nix to know what the user means in this case (should the string starting with `/` be the content or the path to the content?).
