From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Tue, 29 Aug 2023 02:17:57 +0000
Message-ID: <251858.c1696668277@nixpkgs.nixlore.dev>
In-Reply-To: <251858@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#issuecomment-1696668277
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I had forgotten to enable the sandbox on macOS on the first build, I hit this issue now: h4llow3En/mac-notification-sys#28

Not sure if there is an easy workaround, I have marked the GUI as supported on Linux only for now.

(Personally, I do not plan to use the GUI, so I'd be happy with packaging the CLI only.)
