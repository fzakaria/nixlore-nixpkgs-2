From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Tue, 09 May 2023 04:59:10 +0000
Message-ID: <229173.r1417872841@nixpkgs.nixlore.dev>
In-Reply-To: <229173@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#pullrequestreview-1417872841
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tiniest of nitpicks: Since Vencord is becoming the top level package, it should probably be `vencord: init ...` rather than `vencord-web-extension: init ...`, since later commits will be `vencord: ... -> ...`
