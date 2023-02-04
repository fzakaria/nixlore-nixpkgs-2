From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscodium: 1.74.3.23010 -> 1.75.0.23033
Date: Sat, 04 Feb 2023 13:44:44 +0000
Message-ID: <214519.c1416755887@nixpkgs.nixlore.dev>
In-Reply-To: <214519@nixpkgs.nixlore.dev>
References: <214519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214519#issuecomment-1416755887
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:sweat_smile: The test failure is not that interesting - the aarch64-linux wayland test is [not regression](//github.com/NixOS/nixpkgs/issues/207234), the others are likely caused by

- https://github.com/microsoft/vscode/pull/168231
