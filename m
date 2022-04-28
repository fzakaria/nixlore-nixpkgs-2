From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Thu, 28 Apr 2022 18:13:50 +0000
Message-ID: <170123.c1112516829@nixpkgs.nixlore.dev>
In-Reply-To: <170123@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#issuecomment-1112516829
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli The test is sort of fixed. It passes if all is well. But since the success condition is `wait_for_console_text` returning, it simply hangs if it should fail. Is that ok to merge, or is there something I can do about it?
