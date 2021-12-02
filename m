From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable oomd by default
Date: Thu, 02 Dec 2021 19:29:12 +0000
Message-ID: <142149.c984935668@nixpkgs.nixlore.dev>
In-Reply-To: <142149@nixpkgs.nixlore.dev>
References: <142149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142149#issuecomment-984935668
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin that is the kernel killing the process, oomd did not kill it. I suspect that's down to highly conservative defaults on oomd settings, for what it's worth.
