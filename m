From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentrack-user-interface.so: invalid ELF header
Date: Tue, 09 Aug 2022 20:20:33 +0000
Message-ID: <185520.c1209834182@nixpkgs.nixlore.dev>
In-Reply-To: <185520@nixpkgs.nixlore.dev>
References: <185520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185520#issuecomment-1209834182
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, once the above PR is merged I will also submit a backport to 22.05. There was indeed a problem with wrapping (but was working in the past, as I was using it almost daily).
