From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 06:58:36 +0000
Message-ID: <237494.c1588662458@nixpkgs.nixlore.dev>
In-Reply-To: <237494@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#issuecomment-1588662458
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to run it locally.

The command I used is: `nix run github:Icy-Thought/nixpkgs/upscayl#upscayl`, the error is: `error: unable to execute '/nix/store/qaavjzab4lhxx64fx7m9mvinshzk8ywa-upscayl-2.5.5/bin/upscayl': No such file or directory`.

Are you missing something like `mv $out/bin/${pname}-${version} $out/bin/${pname}` ?
