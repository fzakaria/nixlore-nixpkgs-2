From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 07:04:39 +0000
Message-ID: <237494.c1588670486@nixpkgs.nixlore.dev>
In-Reply-To: <237494@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#issuecomment-1588670486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Nothing changed besides the `name` and building locally does not break.. huh??~ the package bin is called upscayl-2.5.5

Are you missing something like `mv $out/bin/${pname}-${version} $out/bin/${pname}` ?
