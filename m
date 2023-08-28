From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: bake wireguard-go in PATH on Darwin
Date: Mon, 28 Aug 2023 06:31:01 +0000
Message-ID: <251911.c1695098222@nixpkgs.nixlore.dev>
In-Reply-To: <251911@nixpkgs.nixlore.dev>
References: <251911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251911#issuecomment-1695098222
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After creating this PR I discovered that wireguard-go was previously in PATH and had, in fact, been removed: #160951 . Let's see what they say.
