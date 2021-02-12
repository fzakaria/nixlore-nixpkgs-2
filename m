From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 12 Feb 2021 21:33:46 +0000
Message-ID: <110615.c778467020@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-778467020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next release will have another wave of configuration files if master stays the same. Format will be the same, but there will be a lot more files.

Mhm. Is there a better way to provide those without having to provide all their content in our module? This becomes a maintenance nightmare otherwise. Is the parser flexible enough to just merge trees? So if there is a default configuration that gets redefined by a later, it would just take the later value? Than we could concatenate default + overrides.
