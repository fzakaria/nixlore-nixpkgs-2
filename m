From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:29:55 +0000
Message-ID: <162460.c1056456521@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056456521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's unfortunate. Do you know where that package originates? The fix _should_ be as simple as using `true` instead of `"true"`.
