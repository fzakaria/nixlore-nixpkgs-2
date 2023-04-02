From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 13.0.1 -> 14.0.0
Date: Sun, 02 Apr 2023 19:47:23 +0000
Message-ID: <224264.c1493424700@nixpkgs.nixlore.dev>
In-Reply-To: <224264@nixpkgs.nixlore.dev>
References: <224264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224264#issuecomment-1493424700
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ci is failing the darwin build on some hash mismatch https://github.com/NixOS/nixpkgs/pull/224264/checks?check_run_id=12451154469 . The different hash is the cargoHash, could it be that the dependencies are different on darwin and on linux ?

@figsoda I'm not sure what he is talking about, I'm running atuin on darwin and don't have a problem. I'm on x86_64.

this release adds support for nushell, should we add it to the `gen-completions` script ?
