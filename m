From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fileSystems: strip trailing slash of mountPoints
Date: Fri, 14 Aug 2020 07:28:48 +0000
Message-ID: <95308.c673932462@nixpkgs.nixlore.dev>
In-Reply-To: <95308@nixpkgs.nixlore.dev>
References: <95308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95308#issuecomment-673932462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about this solution: https://github.com/NixOS/nixpkgs/pull/95406
This avoids duplicate mountpoints and improves validation.
