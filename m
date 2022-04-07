From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 07 Apr 2022 00:26:48 +0000
Message-ID: <163082.c1090955749@nixpkgs.nixlore.dev>
In-Reply-To: <163082@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#issuecomment-1090955749
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick look what you want is `buildPythonApplication` with `format` set to `other`. That would make your `buildInputs` looks less messy, as you could use `propagatedBuildInputs` without wrapping the python interpreter.
