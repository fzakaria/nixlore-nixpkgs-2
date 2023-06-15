From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Thu, 15 Jun 2023 21:51:43 +0000
Message-ID: <230307.c1593766271@nixpkgs.nixlore.dev>
In-Reply-To: <230307@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#issuecomment-1593766271
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is related. Wireshark was broken on x86_64-darwin before this PR (see comment above), also the error message (on Hydra, don't have a macOS handy to test) indicates that it is likely related to a macOS SDK issue (see also https://github.com/NixOS/nixpkgs/issues/210558).,
