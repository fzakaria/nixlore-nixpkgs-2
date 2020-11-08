From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.nixpkgs: unmark as broken
Date: Sun, 08 Nov 2020 17:11:48 +0000
Message-ID: <103151.c723638622@nixpkgs.nixlore.dev>
In-Reply-To: <103151@nixpkgs.nixlore.dev>
References: <103151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103151#issuecomment-723638622
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: oh, I see now!

pythonix dependency looks broken (builds, doesn't import) on all versions but 3.8, what should I do wrt that, mark pythonix conditionally broken and unmark this one? disable pythonix conditionally? disable this one conditionally?

cc @Mic92
