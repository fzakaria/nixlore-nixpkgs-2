From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sun, 21 May 2023 19:49:45 +0000
Message-ID: <215400.c1556274399@nixpkgs.nixlore.dev>
In-Reply-To: <215400@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#issuecomment-1556274399
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't eval correctly, FWIW. `optionals (!isDarwin) [ pkg-config ];`, not `optionals !isDawrin [ pkg-config ];` I believe.
