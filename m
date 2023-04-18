From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity fails: cannot write to `/run/user/1000`
Date: Tue, 18 Apr 2023 04:52:45 +0000
Message-ID: <221992.c1512430565@nixpkgs.nixlore.dev>
In-Reply-To: <221992@nixpkgs.nixlore.dev>
References: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992#issuecomment-1512430565
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any relevant output if you run it in a terminal? Can you confirm if the tmpfs is maybe indeed full using `df -h /run/user/1000`?
