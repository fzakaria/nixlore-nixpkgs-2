From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crazydiskinfo: init at version 1.1.0
Date: Mon, 16 Jan 2023 06:06:55 +0000
Message-ID: <210978.c1383535186@nixpkgs.nixlore.dev>
In-Reply-To: <210978@nixpkgs.nixlore.dev>
References: <210978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210978#issuecomment-1383535186
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It's considered proper to add yourself to the maintainers list in a separate commit before adding the package
- If you replace a phase, make sure to `runHook` the pre and post phase hooks in your replacement
- Are all of these tweaks necessary? That configure phase is pretty suspect at a glance. Won't that build the project? The build should be in the build phase.
