From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Fri, 28 Apr 2023 08:44:12 +0000
Message-ID: <215450.c1527202048@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1527202048
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek the browsers installed by `playwright install` wont work on nixos as you noticed, they can't link dynamically. Your playwright should use the browsers passed via PLAYWRIGHT_BROWSERS_PATH. What might happen (I am still new to playwright) is that playwright is picky when it comes to browser choice, the folder must be named with the same version as your plawyright. Maybe let's stop hijacking this thread and create a new one with a proper Minimal Working Example, ideally a test we could just add to nixpkgs ?
