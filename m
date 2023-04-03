From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network_cmds: unconditionally exclude Unbound
Date: Mon, 03 Apr 2023 01:32:44 +0000
Message-ID: <224423.c1493513643@nixpkgs.nixlore.dev>
In-Reply-To: <224423@nixpkgs.nixlore.dev>
References: <224423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224423#issuecomment-1493513643
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these appear to be related to the change.
* hyprspace fails because one of its dependencies doesn’t support building with Go 1.18;
* swtpm is probably sandbox-related; and
* isabelle is also probably sandbox-related (reports an error when it tries to write to `/tmp/isabelle-` during the build).
