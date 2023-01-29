From: "joelkoen" <joelkoen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rich-cli: --pager does not work
Date: Sun, 29 Jan 2023 01:51:07 +0000
Message-ID: <211987.c1407534488@nixpkgs.nixlore.dev>
In-Reply-To: <211987@nixpkgs.nixlore.dev>
References: <211987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211987#issuecomment-1407534488
X-GitHub-Login: joelkoen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue occurs because rich-cli isn't compatible with the newer rich version we have in nixpkgs. I'm not sure what the go is here as rich-cli hasn't been updated for a while (since Jun 21, 2022).
