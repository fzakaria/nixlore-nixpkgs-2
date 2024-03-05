From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 05 Mar 2024 23:48:37 +0000
Message-ID: <241989.c1979827406@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1979827406
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PowerUser64 is it working also without the proprietary vst? If so, you can maybe create two packages like we do for bespokesynth, one fully open source and one that is not.

That is an interesting question, it reminds me of https://github.com/Xaymar/vst2sdk, maybe I should ask falkTX (maintainer of jackass) if it could be written to include it instead of the proprietary vst sdk. However I'm guessing that's not what you were asking about. Unfortunately there aren't any versions of this plugin that don't use the proprietary vst sdk such as some other plugins do (like an lv2, vst3, or clap version). If there were other versions I'd say we should do that. I'll mention this to falk.
