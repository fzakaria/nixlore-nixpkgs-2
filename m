From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: init at 1.0.0
Date: Thu, 15 Sep 2022 18:34:17 +0000
Message-ID: <189729.c1248459042@nixpkgs.nixlore.dev>
In-Reply-To: <189729@nixpkgs.nixlore.dev>
References: <189729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189729#issuecomment-1248459042
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. One question: what is `autoPatchelfHook` used for?

I've used it to fix RPATHs for libraries in `lib`. Not sure if this is still needed now that we specify the cmake flag. Let me check that.
