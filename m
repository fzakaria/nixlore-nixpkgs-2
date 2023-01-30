From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Mon, 30 Jan 2023 13:03:57 +0000
Message-ID: <203976.c1408596997@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1408596997
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't have this specific issue anymore. Instead of getting `ERRCONNECT_TLS_CONNECT_FAILED (0x00020008)`, I now get `ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]` with a `BIO_read returned a system error 11: Resource temporarily unavailable` shortly before, which I suppose I'll need to look up separately now

EDIT: Oh cool, now I seem to get either of these errors when running the same thing multiple times
