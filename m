From: "useranon350" <useranon350@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stoken causes ostree unusable on non-graphical systems
Date: Fri, 28 Feb 2025 13:12:19 +0000
Message-ID: <189550.c2690618431@nixpkgs.nixlore.dev>
In-Reply-To: <189550@nixpkgs.nixlore.dev>
References: <189550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189550#issuecomment-2690618431
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue trying to avoid pulling in GTK-3 on a headless system. The underlying issue is that stoken and stoken-gui aren't split into separate packages.
