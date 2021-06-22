From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Tue, 22 Jun 2021 19:43:16 +0000
Message-ID: <127389.c866281102@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-866281102
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ksysguard` is missing from srcs, it was completely removed from upstream (You can see it at https://download.kde.org/stable/plasma/5.21.5/, but not at https://download.kde.org/stable/plasma/5.22.0/).
`libksysguard` is still present, it is provided as a different package
