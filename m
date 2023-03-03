From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PAM service fixups for plasma5 and sddm
Date: Fri, 03 Mar 2023 13:32:19 +0000
Message-ID: <217578.c1453539158@nixpkgs.nixlore.dev>
In-Reply-To: <217578@nixpkgs.nixlore.dev>
References: <217578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217578#issuecomment-1453539158
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, actually disabling it for `login` might be a good alternative. Just checked - it works everywhere where I want it.
EDIT: not everywhere, tty login doesn't use fprintd anymore, but I guess, I can live without it :)
