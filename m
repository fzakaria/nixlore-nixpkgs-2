From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Fri, 17 Feb 2023 23:31:41 +0000
Message-ID: <215715.c1435394080@nixpkgs.nixlore.dev>
In-Reply-To: <215715@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#issuecomment-1435394080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not it make more sense to keep the test failing until it is properly fixed (e.g. using emulator to generate the loaders), rather than mask the broken runtime behaviour?
