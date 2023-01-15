From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4-dev: 4141 -> 4147
Date: Sun, 15 Jan 2023 19:37:02 +0000
Message-ID: <209894.c1383233291@nixpkgs.nixlore.dev>
In-Reply-To: <209894@nixpkgs.nixlore.dev>
References: <209894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209894#issuecomment-1383233291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plug-in host now depends on SQLite, crashing otherwise:

```
error: plugin_host-3.3 has exited unexpectedly, some plugin functionality won't be available until Sublime Text has been restarted
```

Fixed it and seems to work.
