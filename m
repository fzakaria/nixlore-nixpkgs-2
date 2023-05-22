From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-session not fully systemd managed
Date: Mon, 22 May 2023 14:46:27 +0000
Message-ID: <228946.c1557352695@nixpkgs.nixlore.dev>
In-Reply-To: <228946@nixpkgs.nixlore.dev>
References: <228946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228946#issuecomment-1557352695
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like `--builtin` is now gone in that MR and e.g. Budgie [also uses `--builtin`](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/v10.7.2/src/session/budgie-desktop.in#L16).
