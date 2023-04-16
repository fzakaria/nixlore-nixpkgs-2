From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write-qt-apps-hook.sh: use make-binary-wrapper for significant speedups
Date: Sun, 16 Apr 2023 21:18:45 +0000
Message-ID: <225881.c1510490421@nixpkgs.nixlore.dev>
In-Reply-To: <225881@nixpkgs.nixlore.dev>
References: <225881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225881#issuecomment-1510490421
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any plan to simplify the wrapper logic? Is it possible? It is not only slow but also as big as ~40KB for one bash wrapper (`stat -L $(which dolphin)`).
