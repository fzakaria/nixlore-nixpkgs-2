From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Thu, 19 May 2022 17:41:30 +0000
Message-ID: <169193.c1132003639@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1132003639
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are willing to reduce security but stop running into this issue, this may also be an option: https://stackoverflow.com/a/71904131. ` git config --global --add safe.directory "*"`.
