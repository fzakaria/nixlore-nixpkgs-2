From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris doesn't use Nvidia GPU in dual graphics laptop
Date: Sun, 08 Jan 2023 00:30:47 +0000
Message-ID: <209408.c1374669737@nixpkgs.nixlore.dev>
In-Reply-To: <209408@nixpkgs.nixlore.dev>
References: <209408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209408#issuecomment-1374669737
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lutris has its own logic for setting which GPU to use accessible in the settings for each game. You may need to enable the discrete GPU flag or select a vulkan ICD.

The vulkan ICD loader dropdown might not work without this Lutris PR https://github.com/lutris/lutris/pull/4652
