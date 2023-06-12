From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build without valgrind
Date: Mon, 12 Jun 2023 07:54:51 +0000
Message-ID: <236688.c1586779525@nixpkgs.nixlore.dev>
In-Reply-To: <236688@nixpkgs.nixlore.dev>
References: <236688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236688#issuecomment-1586779525
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we disable it because its rather huge, and having it as runtime dep is really not required, and I think nearly nobody needs it as runtime dep.
