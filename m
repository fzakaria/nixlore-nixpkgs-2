From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add disableNagMessage
Date: Sun, 24 Jan 2021 04:46:15 +0000
Message-ID: <110633.c766290826@nixpkgs.nixlore.dev>
In-Reply-To: <110633@nixpkgs.nixlore.dev>
References: <110633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110633#issuecomment-766290826
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only thing I would test whether `parallel` is okay with getting passed `--will-cite` twice, in order to not break existing calls that include it. We might have to deduplicate it.
