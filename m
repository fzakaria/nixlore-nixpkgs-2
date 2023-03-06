From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.acompressor: Init at 0.35.1
Date: Mon, 06 Mar 2023 15:14:31 +0000
Message-ID: <219348.c1456322025@nixpkgs.nixlore.dev>
In-Reply-To: <219348@nixpkgs.nixlore.dev>
References: <219348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219348#issuecomment-1456322025
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dawidsowa @rileyinman Would you be open to refactoring the derivations of scripts shipping with mpv?

Currently the definitions of `acompressor`, `autocrop`, `autodeint`, and `autoload` are mostly duplicate, with the script name and description being the only meaningful differences.
