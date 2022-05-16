From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce4-dev-tools: add hook properly
Date: Mon, 16 May 2022 02:13:53 +0000
Message-ID: <173065.c1127143271@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065#issuecomment-1127143271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the setup hook is standalone in native build inputs, then you want target offset. If it's part of another build input then you want host offset.
