From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Tue, 20 Sep 2022 21:54:23 +0000
Message-ID: <186976.c1252954233@nixpkgs.nixlore.dev>
In-Reply-To: <186976@nixpkgs.nixlore.dev>
References: <186976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186976#issuecomment-1252954233
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because the lldb and its libraries are separate derivations, so when the bundled lldb gets replaced it doesn't have access to the libraries. Can you see if #192144 fixes the issue?
