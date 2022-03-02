From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:15:17 +0000
Message-ID: <162460.c1056432489@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056432489
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeDesktopItem` shouldn't be involved here whatsoever. Can you try building it with `--show-trace` to see where it's invoked?
