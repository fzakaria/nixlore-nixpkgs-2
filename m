From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Thu, 28 Apr 2022 20:55:21 +0000
Message-ID: <144814.c1112646299@nixpkgs.nixlore.dev>
In-Reply-To: <144814@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#issuecomment-1112646299
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and confirmed that the closure size is roughly as expected (852M -> 430M), and that the module can be imported and create tensors.
