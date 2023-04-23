From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/roundcube: fix remote postgresql server
Date: Sun, 23 Apr 2023 15:15:54 +0000
Message-ID: <227782.c1519090701@nixpkgs.nixlore.dev>
In-Reply-To: <227782@nixpkgs.nixlore.dev>
References: <227782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227782#issuecomment-1519090701
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rereading the documentation of .pgpass, the file may contain several lines and commented lines. We can document that several lines are not supported, but this PR should probably be amended to strip newlines from passwords (many text editors silently add trailing newlines to files) and to ignore comments.
