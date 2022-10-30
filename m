From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensile: init at 4.34.0-5.3.1
Date: Sun, 30 Oct 2022 00:59:01 +0000
Message-ID: <197719.c1296044947@nixpkgs.nixlore.dev>
In-Reply-To: <197719@nixpkgs.nixlore.dev>
References: <197719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197719#issuecomment-1296044947
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigation, particularly using ``rocBLAS``, I am fairly certain this can be merged as-is.
However, Tensile can use ``rocminfo``, ``rocm-smi``, and ``hip`` at runtime.
I am torn on whether I want to include these as ``propogatedBuildInputs``, so if anyone thinks I should or should not, please let me know.
In the meantime, marking this as ready on the tracker.
