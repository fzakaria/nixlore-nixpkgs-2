From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blast-bin: 2.13.0 -> 2.14.1
Date: Fri, 06 Oct 2023 20:25:57 +0000
Message-ID: <259418.c1751365842@nixpkgs.nixlore.dev>
In-Reply-To: <259418@nixpkgs.nixlore.dev>
References: <259418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259418#issuecomment-1751365842
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `sourceProvenance = with sourceTypes; [ binaryNativeCode ];` to `meta` for this package.
