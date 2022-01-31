From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: pass verbose flag from stage-1
Date: Mon, 31 Jan 2022 18:32:45 +0000
Message-ID: <157403.c1026083887@nixpkgs.nixlore.dev>
In-Reply-To: <157403@nixpkgs.nixlore.dev>
References: <157403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157403#issuecomment-1026083887
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ  @cole-h 
Let's check `cmdline` and if it contains 
1) `quite` = no messages from stage-1/2
2) `debug` = `set -x` in stage-1/2 + info messages
3) neither = only info messages from stage-1/2

Ready to implement if sounds okay
