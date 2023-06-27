From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-13
Date: Tue, 27 Jun 2023 14:51:27 +0000
Message-ID: <231609.c1609665181@nixpkgs.nixlore.dev>
In-Reply-To: <231609@nixpkgs.nixlore.dev>
References: <231609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231609#issuecomment-1609665181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked it on a slightly newer version than is here, and it seemed to get stuck on mounting. Probably was like actively upgrading the file system. I gave up after multiple hours. Maybe an explicit fsck is needed before the first mount? I believe it should work on a freshly formatted bcachefs pool though
