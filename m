From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: refactor config generation
Date: Thu, 19 Oct 2023 17:20:19 +0000
Message-ID: <242693.c1771411003@nixpkgs.nixlore.dev>
In-Reply-To: <242693@nixpkgs.nixlore.dev>
References: <242693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242693#issuecomment-1771411003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I don't know for sure, this feels like it might break something. Is there reason to believe there are no occurrences of configurations where people will put something in `extraConfig` that depends on the plugins already being evaluated?
