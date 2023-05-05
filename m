From: "skeet70" <skeet70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to change settings in kooha
Date: Fri, 05 May 2023 16:48:52 +0000
Message-ID: <229406.c1536518494@nixpkgs.nixlore.dev>
In-Reply-To: <229406@nixpkgs.nixlore.dev>
References: <229406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229406#issuecomment-1536518494
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue on NIxOS w/sway. Set `programs.dconf.enable = true` and rebuilt, which fixed it.
