From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita doesn't build.
Date: Thu, 05 Jan 2023 09:22:20 +0000
Message-ID: <209000.c1371969686@nixpkgs.nixlore.dev>
In-Reply-To: <209000@nixpkgs.nixlore.dev>
References: <209000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209000#issuecomment-1371969686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you're using tmpfs and that's where it doesn't fit?

Anyway, it succeeded after restarting, so I'd close this.  The build is probably expensive and that can cause issues unfortunately, but I think it will be hard for us to improve.
