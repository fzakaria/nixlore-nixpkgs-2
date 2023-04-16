From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Sun, 16 Apr 2023 04:15:02 +0000
Message-ID: <202114.c1510044882@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1510044882
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> : CommandLine Error: Option 'disable-symbolication' registered more than once!
> LLVM ERROR: inconsistency in registered CommandLine options
> ```

I think this could be related to an issue https://github.com/root-project/root/issues/12156 that we see when upgrading to ROOT 6.28  in #215187. You should be seeing errors about duplicate symbols from the linker.
