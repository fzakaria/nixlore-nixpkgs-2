From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Wed, 23 Aug 2023 11:03:15 +0000
Message-ID: <250929.c1689759911@nixpkgs.nixlore.dev>
In-Reply-To: <250929@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#issuecomment-1689759911
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Around lifting to top level, this is needed as a dependency to paddle_ocr, so most likely we should keep it here.

Let me have a look at the problem on linux-x86_64 (I'm assuming you're on that platform).
