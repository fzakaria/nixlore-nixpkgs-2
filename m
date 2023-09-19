From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.10.1 -> 0.10.2
Date: Tue, 19 Sep 2023 20:43:56 +0000
Message-ID: <256178.c1726440777@nixpkgs.nixlore.dev>
In-Reply-To: <256178@nixpkgs.nixlore.dev>
References: <256178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256178#issuecomment-1726440777
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the vulnerable libwebp is still bundled, but only used for encoding; thus avoiding the known vulnerable code path.
