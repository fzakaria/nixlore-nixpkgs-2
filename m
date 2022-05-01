From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Tesseract 5 & update Tessdata to 4.1.0
Date: Sun, 01 May 2022 21:27:43 +0000
Message-ID: <170653.c1114341020@nixpkgs.nixlore.dev>
In-Reply-To: <170653@nixpkgs.nixlore.dev>
References: <170653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170653#issuecomment-1114341020
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/erikarvstedt/nixpkgs/commits/add/tesseract5-ea) fixes `fetch-language-hashes`.

Both v3 and v4.1 language data hashes should be reproducible via `fetch-language-hashes`.
We have two options:
- Use the old `base32` format for the v4.1 hashes
- Use the new `SRI` format for v4.1 (like proposed in this PR), convert v3 to `SRI`, switch `fetch-language-hashes` to `SRI`.

@jtojnar, what do you prefer?
