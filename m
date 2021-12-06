From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Midnight Commander Editor syntax highlighting appears to be broken
Date: Mon, 06 Dec 2021 19:24:09 +0000
Message-ID: <149099.c987109568@nixpkgs.nixlore.dev>
In-Reply-To: <149099@nixpkgs.nixlore.dev>
References: <149099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149099#issuecomment-987109568
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the scary and unlikely scenarios would be a machine crash right after that file was created for the first time (zeroing out is a frequent `ext4` behaviour). More probable version is a bad migration from previous versions (I never encountered it myself) or explicit syntax file edit in the past that became incompatible.
