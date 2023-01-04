From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Wed, 04 Jan 2023 16:14:30 +0000
Message-ID: <208766.c1371130615@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1371130615
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add another condition that hashedPassword must not be "" or "!". Although no idea if that is important. What I gather from the /etc/shadow file is that hashed passwords always start with $.
