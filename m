From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Any way to support an attr that provides viable paths at build-time to a suitable run-time `sudo`?
Date: Wed, 26 May 2021 20:31:57 +0000
Message-ID: <124536.c849097368@nixpkgs.nixlore.dev>
In-Reply-To: <124536@nixpkgs.nixlore.dev>
References: <124536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124536#issuecomment-849097368
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 promptly pointed out a misunderstanding in chat that makes it clear that the problem is a little bigger and more complicated than this solution can actually address. (I do still have the problem/need here, and would still like to discuss it).

I tested the actual `sudo` as working on macOS, and only tested that I could *resolve* sudo to an executable on both macOS/Linux--didn't realize the top-level linux `sudo` package also has the setuid issue.
