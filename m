From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: 2.06 -> 2.07
Date: Mon, 13 Feb 2023 13:01:27 +0000
Message-ID: <210839.c1427903459@nixpkgs.nixlore.dev>
In-Reply-To: <210839@nixpkgs.nixlore.dev>
References: <210839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210839#issuecomment-1427903459
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Fetch `lesspipe` from cachix
2. Open a clean bash shell
3. Follow the instructions in readme to set `LESSOPEN`
4. Use `less` to read `/proc/config.gz`
5. The output is plain text

I don't have `strings` in PATH, maybe my test just did not go through that code path.
