From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Thu, 03 Sep 2020 20:10:39 +0000
Message-ID: <96991.c686729039@nixpkgs.nixlore.dev>
In-Reply-To: <96991@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#issuecomment-686729039
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 I don't think it needs to be as complicated as that, since autologin happens it can be placed in `environment.interactiveShellInit`.
