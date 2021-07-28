From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Wed, 28 Jul 2021 18:41:50 +0000
Message-ID: <131826.c888535165@nixpkgs.nixlore.dev>
In-Reply-To: <131826@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#issuecomment-888535165
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been looking a bit more into this, why has the building switched from cmake to make? Is that to support cross-compilation?

Anyhow, that switch has broken / changed the output folder where the files are stored:

[diffoscope output](https://github.com/NixOS/nixpkgs/files/6895735/output.html.txt)
