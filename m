From: "raphamorim" <raphamorim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Sun, 18 Jun 2023 06:43:33 +0000
Message-ID: <237664.c1595991584@nixpkgs.nixlore.dev>
In-Reply-To: <237664@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#issuecomment-1595991584
X-GitHub-Login: raphamorim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It works, but it has a bigger deadzone compared to xfce terminal and others and has this delay when switching back to it.

@lucasew would you mind test with `~/.config/rio/config.toml` adding `performance = "Low"`?
