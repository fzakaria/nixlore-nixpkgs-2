From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ctranslate2: add withOneDNN, withOpenblas, withRuy
Date: Thu, 15 Jun 2023 16:04:55 +0000
Message-ID: <237788.c1593348201@nixpkgs.nixlore.dev>
In-Reply-To: <237788@nixpkgs.nixlore.dev>
References: <237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237788#issuecomment-1593348201
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, still the same error. Seems like faster-whisper does not like oneDNN. I'm on x86_64-linux.

Also, not sure why you moved openmp to darwin only, and exposed `withRuy`, when we don't even have ruy packaged up.
