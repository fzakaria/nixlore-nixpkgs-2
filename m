From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Sun, 13 Dec 2026 09:58:32 +0000
Message-ID: <577286.c7670154845@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-7670154845
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer this is just the web app; you are not expected to run it, you just serve it by pointing e.g. nginx to it. sable-desktop, which would produce the binary you can run, is a seperate PR which depends on this and mainly wraps it in an electron runtime.
