From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Add postInstall option
Date: Tue, 18 May 2021 19:36:43 +0000
Message-ID: <123469.r662495740@nixpkgs.nixlore.dev>
In-Reply-To: <123469@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469#pullrequestreview-662495740
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, I approve of adding feature flags to reduce closure size, thanks for this work! Is removing folders like this likely to cause crashes at runtime, or does Quartus gracefully handle the case where these folders have been removed?

It might also be worth splitting quartus into `quartus` and `quartus-unwrapped` top-level packages, so that people can override the base package more easily.
