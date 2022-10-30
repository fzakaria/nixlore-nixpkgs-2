From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.pyatmo: 7.2.0 -> 7.3.0
Date: Sun, 30 Oct 2022 22:48:08 +0000
Message-ID: <198726.c1296368882@nixpkgs.nixlore.dev>
In-Reply-To: <198726@nixpkgs.nixlore.dev>
References: <198726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198726#issuecomment-1296368882
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like H-A doesn't support 7.3.0 yet, see https://github.com/home-assistant/core/pull/81271 (getting reverted due to the same test failures)

@fabaff any objection to adding `passthru.tests = [ home-assistant-component-tests.netatmo ]` or something along those lines to this package?
