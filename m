From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: G'Mic missing from Krita
Date: Sun, 28 Jan 2024 14:29:53 +0000
Message-ID: <163645.c1913616453@nixpkgs.nixlore.dev>
In-Reply-To: <163645@nixpkgs.nixlore.dev>
References: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645#issuecomment-1913616453
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelgenio

- If you want to remove the original gmic-qt and change it to krita's fork, I believe it will conflict with the previous one, and I would therefore vote against it
- If you want to keep the fork along with the original, it's fine! You can use overrideAttrs magic in order to reuse the previous expression. Look at `advcpmv` as an example for inspiration.
