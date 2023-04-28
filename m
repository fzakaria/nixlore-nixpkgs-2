From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Fri, 28 Apr 2023 09:10:48 +0000
Message-ID: <223240.c1527241717@nixpkgs.nixlore.dev>
In-Reply-To: <223240@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#issuecomment-1527241717
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, conditionally enabling in `gdb` sounds very reasonable. Let me try to add a trivial solution:  https://github.com/NixOS/nixpkgs/pull/228697

Can you give it a try?
