From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Tesseract 5 & update Tessdata to 4.1.0
Date: Mon, 02 May 2022 11:42:30 +0000
Message-ID: <170653.c1114755696@nixpkgs.nixlore.dev>
In-Reply-To: <170653@nixpkgs.nixlore.dev>
References: <170653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170653#issuecomment-1114755696
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar recommended to move the test into a separate derivation to minimize the build-time closure.
[Here's the fixup](https://github.com/erikarvstedt/nixpkgs/commits/add/tesseract5-ea-3).
`git fetch https://github.com/erikarvstedt/nixpkgs add/tesseract5-ea-3:add/tesseract5-ea-3`
