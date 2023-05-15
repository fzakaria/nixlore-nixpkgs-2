From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Mon, 15 May 2023 14:14:59 +0000
Message-ID: <231062.c1547956043@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1547956043
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress here: https://github.com/knl/nixpkgs/commit/5fda294083f25ad3dafa6559c0d10cc347367d16. However, it still doesn't work out of the box. When I start the application, I'm prompted by the "Enable Accessibility" prompt. However, the entry there is not "Espanso", but "bash". Once I enable it for bash, the prompt disappears, however, the daemon doesn't work. If I instead manually start `result/bin/espanso start`, I get `Espanso` under Accessibility part of "Privacy & Security" tab.

I don't know how to go around this issue, suggestions welcome :)
