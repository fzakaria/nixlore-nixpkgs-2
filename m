From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-odbc: fix build with clang 16 on Darwin
Date: Thu, 05 Oct 2023 13:27:47 +0000
Message-ID: <253532.r1659866583@nixpkgs.nixlore.dev>
In-Reply-To: <253532@nixpkgs.nixlore.dev>
References: <253532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253532#pullrequestreview-1659866583
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

The errors I get before this commit include the functions `lseek, read, write` and `close` in addition to `sleep`. I assume this is expected?
