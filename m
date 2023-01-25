From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-widevine: 4.10.2449.0 -> 4.10.2557.0
Date: Wed, 25 Jan 2023 03:24:09 +0000
Message-ID: <208534.c1403047516@nixpkgs.nixlore.dev>
In-Reply-To: <208534@nixpkgs.nixlore.dev>
References: <208534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208534#issuecomment-1403047516
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `vivaldi-widevine` and `widevine-cdm` is essentially the same thing, with `vivaldi-widevine` producing a *better looking* output (having things installed into `$out/share/google/chrome/WidevineCdm` rather than directly inside `$out`). Shall we merge them?
