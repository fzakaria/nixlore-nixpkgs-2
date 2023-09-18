From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Mon, 18 Sep 2023 13:12:25 +0000
Message-ID: <254798.c1723382836@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1723382836
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @delroth `tutanota-desktop` was updated and merged recently (#255335). Would that count?

Looks like that new version contains https://github.com/tutao/tutanota/commit/e2c9ac1f93bab36f5ffdf869051a29a3167c2a2a which is a proper fix. Thanks for the pointer! Just needs backport to 23.05 now.
