From: "nasadorian" <nasadorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename incorrectly named vim Dracula plugin
Date: Sat, 15 Aug 2020 14:47:58 +0000
Message-ID: <95371.c674407126@nixpkgs.nixlore.dev>
In-Reply-To: <95371@nixpkgs.nixlore.dev>
References: <95371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95371#issuecomment-674407126
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Another option would be to special-case the script to avoid using the key `vim` and defaulting to `owner-repo`. So in this case `dracula-vim` would be the resulting key. There might be other plugins out there that have this issue.
