From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Fri, 03 Jul 2020 23:51:05 +0000
Message-ID: <91238.c653697208@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-653697208
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that commit 470ce4784e825663dd3357c4e8de07b8012e354f triggers a spurious warning, e.g. for `users.extraUsers.root.password = "";` or `users.extraUsers.root.password = "a";` (i came here via bisection of it).
