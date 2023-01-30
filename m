From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Mon, 30 Jan 2023 16:53:15 +0000
Message-ID: <207552.c1408975652@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1408975652
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, with https://github.com/NixOS/nixpkgs/pull/213158, you should have 7000-series support in mesa by default.

You could try building your system with staging-next which already has the PR inside it: https://github.com/NixOS/nixpkgs/pull/211923 https://nixpk.gs/pr-tracker.html?pr=213158  
(staging-next will become the next master/unstable, it's not as scary as it sounds.)
