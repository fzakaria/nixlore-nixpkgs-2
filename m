From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Fri, 10 Mar 2023 22:01:49 +0000
Message-ID: <133604.c1464528692@nixpkgs.nixlore.dev>
In-Reply-To: <133604@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#issuecomment-1464528692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to avoid dumping potentially binary files to the terminal if the decoder fails, based on @samueldr's feedback on Matrix, and also made the error text be displayed if the decoder returns non-zero.
