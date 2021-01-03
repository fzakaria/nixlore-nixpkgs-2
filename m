From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sun, 03 Jan 2021 22:12:52 +0000
Message-ID: <97070.c753683424@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-753683424
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should do this:

- We don't do static libs in `dev` elsewhere
- We try to do shared libs by defalut
- I did this for Nix itself to help make cross compilation more robust: https://github.com/NixOS/nix/blob/8a2ce0f455da32bc20978e68c0aad9efb4560abc/flake.nix#L214
