From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix the guard variable for /etc/set-environment
Date: Wed, 29 Mar 2023 11:32:32 +0000
Message-ID: <223696.c1488428497@nixpkgs.nixlore.dev>
In-Reply-To: <223696@nixpkgs.nixlore.dev>
References: <223696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223696#issuecomment-1488428497
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, using a quoted heredoc (i.e: `<< 'EOF'`, notice the quotes) would also have worked since you don't actually need any variable interpolation in this instance.
