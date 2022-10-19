From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: use -m not -f for readlink
Date: Wed, 19 Oct 2022 05:50:48 +0000
Message-ID: <181658.c1283465715@nixpkgs.nixlore.dev>
In-Reply-To: <181658@nixpkgs.nixlore.dev>
References: <181658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181658#issuecomment-1283465715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the option can fail successfully, I think is more correct than what we have currently.
