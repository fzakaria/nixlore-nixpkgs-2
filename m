From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 11:15:53 +0000
Message-ID: <102764.c723025645@nixpkgs.nixlore.dev>
In-Reply-To: <102764@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#issuecomment-723025645
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also there's a CI error: https://gist.github.com/8c196d662581f9b286124260f14a20a6

@doronbehar Thanks, this should be fixed now. I had used `optionals` when I should have used `optional`.
