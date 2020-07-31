From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.4.3 -> 4.7.0 (linux), 4.6.0 -> 4.8.0 (darwin)
Date: Fri, 31 Jul 2020 19:53:52 +0000
Message-ID: <94337.c667323271@nixpkgs.nixlore.dev>
In-Reply-To: <94337@nixpkgs.nixlore.dev>
References: <94337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94337#issuecomment-667323271
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Linux, it looks like we need more deps, libdrm and mesa it seems:
> 
> ```
> /nix/store/c8m5gvpb4b65pc3rfp9r9mzqxx5ws2jq-slack-4.7.0/lib/slack/slack: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
> ```

Added, try it now.
