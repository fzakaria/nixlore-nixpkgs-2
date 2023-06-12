From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fclones: 0.31.1 -> 0.32.1
Date: Mon, 12 Jun 2023 16:51:18 +0000
Message-ID: <237351.c1587700972@nixpkgs.nixlore.dev>
In-Reply-To: <237351@nixpkgs.nixlore.dev>
References: <237351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237351#issuecomment-1587700972
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this doesnbt build the gui correct ? passes nixpkgs-review here

Yeah just the CLI, I think the GUI would best be packaged separately since it depends on GTK4 and will make the closure much larger.
