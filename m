From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Tue, 07 Jun 2022 00:12:00 +0000
Message-ID: <175998.c1148056217@nixpkgs.nixlore.dev>
In-Reply-To: <175998@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#issuecomment-1148056217
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SGTM. I see low risk of breaking usecases, and since feedbackd is typically used on aarch64, I can see how cross-compilation would be convenient.

Have you tried compilation via binfmt? That should work, even without cross-compilation.
