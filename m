From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: meta.mainProgram
Date: Tue, 22 Aug 2023 17:48:44 +0000
Message-ID: <250668.c1688649567@nixpkgs.nixlore.dev>
In-Reply-To: <250668@nixpkgs.nixlore.dev>
References: <250668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250668#issuecomment-1688649567
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this required? I thought mainProgram falls back to the package name if its not explicitly defined? Or should we always set mainProgram?

`lib.getExe` warns when mainProgram is missing.
