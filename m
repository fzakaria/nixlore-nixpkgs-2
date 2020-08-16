From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.16.175 -> 0.16.998, switch to Mono, adding Darwin support
Date: Sun, 16 Aug 2020 04:02:20 +0000
Message-ID: <94839.c674475711@nixpkgs.nixlore.dev>
In-Reply-To: <94839@nixpkgs.nixlore.dev>
References: <94839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94839#issuecomment-674475711
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to even newer version in the meantime. One consequence of the Mono change is that Jackett appears to display a banner message at first run suggesting the use of a self-contained binary instead, in the interest of performance. This message persists only until settings have been applied and saved. I think that message is probably misguided, and would personally consider suppressing it.
