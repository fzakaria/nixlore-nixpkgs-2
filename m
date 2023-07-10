From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb java client native library missing
Date: Mon, 10 Jul 2023 08:16:19 +0000
Message-ID: <242576.c1628465684@nixpkgs.nixlore.dev>
In-Reply-To: <242576@nixpkgs.nixlore.dev>
References: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576#issuecomment-1628465684
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libfdb_c.so` is located in `${foundationdb.lib}/lib`, you'll probably want to add this path to `LD_LIBRARY_PATH`.
