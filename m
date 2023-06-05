From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: compress src to not exceed hydra limit
Date: Mon, 05 Jun 2023 15:30:10 +0000
Message-ID: <236060.c1577022850@nixpkgs.nixlore.dev>
In-Reply-To: <236060@nixpkgs.nixlore.dev>
References: <236060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236060#issuecomment-1577022850
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlinks in the tar archive were broken by the `--transform` option. Fixed by adding the `S` flag to the transform expression.
