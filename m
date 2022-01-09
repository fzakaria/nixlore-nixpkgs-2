From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Sun, 09 Jan 2022 06:06:35 +0000
Message-ID: <153441.c1008237047@nixpkgs.nixlore.dev>
In-Reply-To: <153441@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#issuecomment-1008237047
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 so I haven't played much with `libredirect` and only ran into this as ti was a dependency. Again something just incidental to what I'm doing. I hope this is only with this one and due to the prelaod/insertion logic for dyld. The `faketime` package has similar issues, and it's the only other reference I could find online. (Though they didn't figure out how to solve it 🙄)
